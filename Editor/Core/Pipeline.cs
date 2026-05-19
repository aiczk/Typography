using System;
using System.Collections.Generic;
using System.Linq;
using Typography.Editor.Drawers;
using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Core
{
    public static class Pipeline
    {
        // Mirrors TEXT_COUNT in Shader/Include/Constants.hlsl.
        public const int LayerCount = 32;

        private static readonly int FontTexture = Shader.PropertyToID("_FontTexture");
        private static Material _generatingMat;

        public static bool IsGenerating(Material mat) => mat != null && _generatingMat == mat;

        public readonly struct GenPlan
        {
            public readonly List<Font> Fonts;
            public readonly List<List<string>> PerFontChars;
            public readonly List<int> UsedFontIndices;
            public readonly string AtlasPath;

            public GenPlan(List<Font> fonts,
                List<List<string>> perFontChars, List<int> usedFontIndices,
                string atlasPath)
            {
                Fonts = fonts;
                PerFontChars = perFontChars;
                UsedFontIndices = usedFontIndices;
                AtlasPath = atlasPath;
            }
        }

        public static void Generate(Material textMat, List<Font> fonts)
        {
            if (_generatingMat != null)
            {
                Debug.LogWarning("[Typography] Generation already in progress; ignoring re-entrant Gen");
                return;
            }

            MaterialFonts.BackfillAllLayerGuids(textMat, fonts);
            MaterialFonts.ResolveAllLayerIndices(textMat);

            var plan = Plan(textMat, fonts);
            if (plan == null) return;

            AssetPaths.EnsureDirectoryExists(plan.Value.AtlasPath);
            _generatingMat = textMat;

            var progressId = Progress.Start("Typography - Processing", "Preparing...");
            Progress.RegisterCancelCallback(progressId, () => true);

            var atlasPathSnapshot = plan.Value.AtlasPath;
            MSDFAtlasGenerator.GenerateAsync(plan.Value, progressId, (atlasPath, metadata) =>
            {
                try
                {
                    if (string.IsNullOrEmpty(atlasPath)) { Progress.Remove(progressId); return; }
                    if (textMat == null)
                    {
                        Debug.LogWarning("[Typography] Source material destroyed during Gen");
                        Progress.Remove(progressId);
                        return;
                    }

                    var atlas = AssetDatabase.LoadAssetAtPath<Texture2D>(atlasPath);
                    if (atlas == null)
                    {
                        Debug.LogError($"[Typography] Failed to load atlas asset: {atlasPath}");
                        Progress.Finish(progressId, Progress.Status.Failed);
                        return;
                    }

                    Progress.Report(progressId, 0.97f, "Baking mesh...");
                    var (mesh, lc, wc, mlw, tcy) = BakeMesh(textMat, metadata, atlasPathSnapshot);

                    Progress.Report(progressId, 0.99f, "Applying to scene...");
                    ApplyToScene(textMat, atlas, metadata, mesh, lc, wc, mlw, tcy);
                    AssetDatabase.SaveAssets();
                    Debug.Log($"[Typography] Atlas {atlasPathSnapshot} ({metadata.Width}x{metadata.Height})");
                    Progress.Finish(progressId, Progress.Status.Succeeded);
                }
                catch (Exception e)
                {
                    Debug.LogError($"[Typography] {e}");
                    Progress.Finish(progressId, Progress.Status.Failed);
                }
                finally
                {
                    _generatingMat = null;
                }
            });
        }

        private static GenPlan? Plan(Material textMat, List<Font> fonts)
        {
            if (textMat == null)
            {
                Debug.LogWarning("[Typography] Source material is null");
                return null;
            }

            var atlasPath = AssetPaths.GetAtlasPathForMaterial(textMat);
            if (string.IsNullOrEmpty(atlasPath))
            {
                Debug.LogError("[Typography] Save the material as an asset before generating.");
                return null;
            }

            var texts = TextDrawer.GetAllTexts(textMat);
            var violations = new List<string>();
            for (var i = 0; i < texts.Count; i++)
            {
                var n = Tokenizer.CountElementsInText(texts[i]);
                if (n > 255) violations.Add($"Layer {i}: {n} elements");
            }
            if (violations.Count > 0)
            {
                Debug.LogError($"[Typography] Element count exceeds limit of 255 per layer:\n  {string.Join("\n  ", violations)}\nSplit text across multiple layers.");
                return null;
            }

            var perFontChars = CollectPerFontCharacters(textMat, fonts.Count);
            var usedFontIndices = new List<int>();
            for (var i = 0; i < fonts.Count; i++)
                if (perFontChars[i].Count > 0)
                    usedFontIndices.Add(i);

            if (usedFontIndices.Count == 0)
            {
                Debug.LogWarning("[Typography] No characters to generate");
                return null;
            }

            return new GenPlan(fonts, perFontChars, usedFontIndices, atlasPath);
        }

        private static (Mesh mesh, int[] lineCounts, int[] wordCounts, float[] maxLineWidthsEm, float[] textCentersYEm) BakeMesh(Material mat, AtlasMetadata metadata, string atlasPath)
        {
            var texts = TextDrawer.GetAllTexts(mat);
            var fontIndices = TextDrawer.GetAllFontIndices(mat, texts.Count);
            var repeaterCounts = GetAllRepeaterCounts(mat, texts.Count);

            var (mesh, lc, wc, mlw, tcy) = MeshBaker.BakeText(texts, fontIndices, repeaterCounts, metadata);
            var meshPath = AssetPaths.GetTextMeshPath(atlasPath);
            var saved = SaveOrUpdateMesh(meshPath, mesh);
            return (saved, lc, wc, mlw, tcy);
        }

        private static void ApplyToScene(Material mat, Texture2D atlas, AtlasMetadata metadata, Mesh mesh, int[] lineCounts, int[] wordCounts, float[] maxLineWidthsEm, float[] textCentersYEm)
        {
            mat.SetTexture(FontTexture, atlas);
            MSDFAtlasGenerator.BakeAtlasParams(mat, metadata);
            ApplyLayerTotals(mat, lineCounts, wordCounts, maxLineWidthsEm, textCentersYEm);
            BlendModeDrawer.SyncBlendPassUse(mat);
            EditorUtility.SetDirty(mat);

            foreach (var renderer in UnityEngine.Object.FindObjectsByType<Renderer>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                foreach (var rmat in renderer.sharedMaterials)
                {
                    if (rmat != mat) continue;
                    AssignMeshToRenderer(renderer, mesh);
                }
            }
        }
        
        private static Mesh SaveOrUpdateMesh(string assetPath, Mesh mesh)
        {
            AssetPaths.EnsureDirectoryExists(assetPath);
            mesh.name = System.IO.Path.GetFileNameWithoutExtension(assetPath);
            var existing = AssetDatabase.LoadAssetAtPath<Mesh>(assetPath);
            if (existing != null)
            {
                existing.Clear();
                EditorUtility.CopySerialized(mesh, existing);
                UnityEngine.Object.DestroyImmediate(mesh);
                return existing;
            }
            AssetDatabase.CreateAsset(mesh, assetPath);
            return AssetDatabase.LoadAssetAtPath<Mesh>(assetPath);
        }

        private static void ApplyLayerTotals(Material mat, int[] lineCounts, int[] wordCounts, float[] maxLineWidthsEm, float[] textCentersYEm)
        {
            for (var i = 0; i < LayerCount; i++)
            {
                var lc = i < lineCounts.Length ? lineCounts[i] : 0;
                var wc = i < wordCounts.Length ? wordCounts[i] : 0;
                var mlw = i < maxLineWidthsEm.Length ? maxLineWidthsEm[i] : 0f;
                var tcy = i < textCentersYEm.Length ? textCentersYEm[i] : 0f;
                mat.SetVector($"_LayerTotals{i}", new Vector4(lc, wc, mlw, tcy));
            }
        }

        private static void AssignMeshToRenderer(Renderer renderer, Mesh mesh)
        {
            if (renderer is SkinnedMeshRenderer smr)
            {
                smr.sharedMesh = mesh;
                EditorUtility.SetDirty(smr);
                return;
            }
            var mf = renderer.GetComponent<MeshFilter>();
            if (mf == null) return;
            mf.sharedMesh = mesh;
            EditorUtility.SetDirty(mf);
        }

        private static List<List<string>> CollectPerFontCharacters(Material mat, int fontCount)
        {
            var perFontChars = new List<List<string>>();
            var perFontSeen = new List<HashSet<string>>();
            for (var i = 0; i < fontCount; i++)
            {
                perFontChars.Add(new List<string>());
                perFontSeen.Add(new HashSet<string>());
            }

            var texts = TextDrawer.GetAllTexts(mat);
            var fontIndices = TextDrawer.GetAllFontIndices(mat, texts.Count);

            for (var i = 0; i < texts.Count; i++)
            {
                var fontIdx = i < fontIndices.Count ? fontIndices[i] : 0;
                if (fontIdx < 0 || fontIdx >= fontCount) continue;

                foreach (var c in Tokenizer.ExtractUniqueElements(texts[i]).Where(c => perFontSeen[fontIdx].Add(c)))
                    perFontChars[fontIdx].Add(c);
            }

            return perFontChars;
        }

        private static List<int> GetAllRepeaterCounts(Material mat, int textCount)
        {
            var counts = new List<int>(textCount);
            for (var i = 0; i < textCount; i++)
            {
                var propName = $"_RepeaterCount{i}";
                counts.Add(mat.HasProperty(propName) ? mat.GetInt(propName) : 0);
            }
            return counts;
        }
    }
}

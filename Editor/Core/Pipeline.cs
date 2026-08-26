using System;
using System.Collections.Generic;
using System.Text;
using Typography.Editor.Drawers;
using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Core
{
    public static class Pipeline
    {
        public const int LayerCount = 32;

        private static readonly int FontTexture = Shader.PropertyToID("_FontTexture");
        private static readonly int[] RepeaterCountIds = BuildPropertyIds("_RepeaterCount");
        private static readonly int[] LayerTotalsIds = BuildPropertyIds("_LayerTotals");
        private static Material _generatingMat;
        private static bool _generationActive;

        public static bool IsGenerating(Material mat) => _generationActive && mat != null && _generatingMat == mat;

        public sealed class LayerGenerationInput
        {
            public readonly ParsedText Text;
            public readonly int FontIndex;
            public readonly int RepeaterCount;

            public LayerGenerationInput(ParsedText text, int fontIndex, int repeaterCount)
            {
                Text = text;
                FontIndex = fontIndex;
                RepeaterCount = repeaterCount;
            }
        }

        public readonly struct GenPlan
        {
            public readonly Font[] Fonts;
            public readonly List<List<int>> PerFontChars;
            public readonly List<int> UsedFontIndices;
            public readonly List<LayerGenerationInput> Layers;
            public readonly string AtlasPath;
            public readonly string InputFingerprint;

            public GenPlan(Font[] fonts,
                List<List<int>> perFontChars, List<int> usedFontIndices,
                List<LayerGenerationInput> layers, string atlasPath, string inputFingerprint)
            {
                Fonts = fonts;
                PerFontChars = perFontChars;
                UsedFontIndices = usedFontIndices;
                Layers = layers;
                AtlasPath = atlasPath;
                InputFingerprint = inputFingerprint;
            }
        }

        public static void Generate(Material textMat)
        {
            if (_generationActive)
            {
                Debug.LogWarning("[Typography] Generation already in progress; ignoring re-entrant Gen");
                return;
            }

            if (textMat == null)
            {
                Debug.LogWarning("[Typography] Source material is null");
                return;
            }

            var plan = Plan(textMat);
            if (plan == null) return;

            var progressId = -1;
            var completed = false;
            try
            {
                _generatingMat = textMat;
                _generationActive = true;

                progressId = Progress.Start("Typography - Processing", "Preparing...");
                Progress.RegisterCancelCallback(progressId, () => true);

                var atlasPathSnapshot = plan.Value.AtlasPath;
                MSDFAtlasGenerator.GenerateAsync(plan.Value, progressId, Complete);

                void Complete(MSDFAtlasGenerator.PreparedAtlas prepared)
                {
                    if (completed) return;
                    completed = true;
                    Mesh preparedMesh = null;
                    try
                    {
                        if (prepared == null)
                        {
                            if (Progress.GetStatus(progressId) == Progress.Status.Canceled)
                                Progress.Remove(progressId);
                            else
                                Progress.Finish(progressId, Progress.Status.Failed);
                            return;
                        }
                        if (textMat == null)
                        {
                            Debug.LogWarning("[Typography] Source material destroyed during Gen");
                            Progress.Finish(progressId, Progress.Status.Failed);
                            return;
                        }
                        if (CaptureInputFingerprint(textMat) != plan.Value.InputFingerprint)
                        {
                            Debug.LogWarning("[Typography] Generation inputs changed while Gen was running; discarded the stale result.");
                            Progress.Finish(progressId, Progress.Status.Failed);
                            return;
                        }

                        Progress.Report(progressId, 0.97f, "Baking mesh...");
                        var baked = MeshBaker.BakeText(plan.Value.Layers, prepared.Metadata);
                        preparedMesh = baked.mesh;

                        Progress.Report(progressId, 0.99f, "Committing assets...");
                        CommitGeneration(textMat, atlasPathSnapshot, prepared.Texture,
                            prepared.Metadata, preparedMesh, baked.lineCounts, baked.wordCounts,
                            baked.maxLineWidthsEm, baked.textCentersYEm);
                        Debug.Log($"[Typography] Atlas {atlasPathSnapshot} ({prepared.Metadata.Width}x{prepared.Metadata.Height})");
                        Progress.Finish(progressId, Progress.Status.Succeeded);
                    }
                    catch (Exception e)
                    {
                        Debug.LogError($"[Typography] {e}");
                        Progress.Finish(progressId, Progress.Status.Failed);
                    }
                    finally
                    {
                        if (prepared?.Texture != null && !AssetDatabase.Contains(prepared.Texture))
                            UnityEngine.Object.DestroyImmediate(prepared.Texture);
                        if (preparedMesh != null && !AssetDatabase.Contains(preparedMesh))
                            UnityEngine.Object.DestroyImmediate(preparedMesh);
                        _generatingMat = null;
                        _generationActive = false;
                    }
                }
            }
            catch (Exception e)
            {
                Debug.LogError($"[Typography] Failed to start generation: {e}");
                if (!completed && progressId >= 0)
                    Progress.Finish(progressId, Progress.Status.Failed);
                _generatingMat = null;
                _generationActive = false;
            }
        }

        private static GenPlan? Plan(Material textMat)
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

            var catalog = MaterialFonts.GetCatalog(textMat);
            var rawTexts = new string[LayerCount];
            var layerGuids = new string[LayerCount];
            var fontIndices = new int[LayerCount];
            var repeaterCounts = new int[LayerCount];
            var parsedTexts = new ParsedText[LayerCount];
            var lastNonEmpty = -1;
            var violations = new List<string>();
            for (var i = 0; i < LayerCount; i++)
            {
                rawTexts[i] = TypographyTextDrawer.GetText(textMat, i) ?? "";
                layerGuids[i] = MaterialFonts.GetLayerFontGuid(textMat, i);
                fontIndices[i] = catalog.IndexOfGuid(layerGuids[i]);
                var repeaterId = RepeaterCountIds[i];
                repeaterCounts[i] = textMat.HasProperty(repeaterId) ? textMat.GetInt(repeaterId) : 0;
                parsedTexts[i] = Tokenizer.Parse(rawTexts[i]);
                if (!string.IsNullOrEmpty(rawTexts[i]))
                    lastNonEmpty = i;

                var parsed = parsedTexts[i];
                if (parsed.ElementCount > 255)
                    violations.Add($"Layer {i}: {parsed.ElementCount} elements (max 255)");
                if (parsed.LineCount > 255)
                    violations.Add($"Layer {i}: {parsed.LineCount} lines (max 255)");

                if (parsed.ElementCount <= 0) continue;
                var fontIndex = fontIndices[i];
                if (fontIndex < 0 || fontIndex >= catalog.Count || catalog.Entries[fontIndex].Font == null)
                    violations.Add($"Layer {i}: assigned font is missing from the Fonts list");
            }
            if (violations.Count > 0)
            {
                Debug.LogError($"[Typography] Generation validation failed:\n  {string.Join("\n  ", violations)}\nFix the listed layers before generating.");
                return null;
            }

            var layers = new List<LayerGenerationInput>(Mathf.Max(lastNonEmpty + 1, 0));
            for (var i = 0; i <= lastNonEmpty; i++)
            {
                layers.Add(new LayerGenerationInput(
                    parsedTexts[i],
                    fontIndices[i],
                    Mathf.Clamp(repeaterCounts[i], 1, 16)));
            }

            var perFontChars = CollectPerFontCharacters(layers, catalog.Count);
            var usedFontIndices = new List<int>();
            for (var i = 0; i < catalog.Count; i++)
                if (perFontChars[i].Count > 0)
                    usedFontIndices.Add(i);

            if (usedFontIndices.Count == 0)
            {
                Debug.LogWarning("[Typography] No characters to generate");
                return null;
            }

            var fingerprint = ComputeInputFingerprint(catalog.RawTag, rawTexts, layerGuids, repeaterCounts);
            return new GenPlan(catalog.CopyFonts(), perFontChars, usedFontIndices, layers, atlasPath, fingerprint);
        }

        private sealed class RendererState
        {
            public Renderer Renderer;
            public SkinnedMeshRenderer SkinnedRenderer;
            public MeshFilter MeshFilter;
            public Mesh Mesh;
            public Bounds LocalBounds;
            public bool Dedicated;
        }

        private static void CommitGeneration(Material mat, string atlasPath,
            Texture2D preparedAtlas, AtlasMetadata metadata, Mesh preparedMesh,
            int[] lineCounts, int[] wordCounts, float[] maxLineWidthsEm, float[] textCentersYEm)
        {
            if (preparedAtlas == null || preparedMesh == null)
                throw new InvalidOperationException("Generation preparation returned a null atlas or mesh");

            var meshPath = AssetPaths.GetTextMeshPath(atlasPath);
            AssetPaths.EnsureDirectoryExists(atlasPath);

            var atlasMain = AssetDatabase.LoadMainAssetAtPath(atlasPath);
            if (atlasMain != null && atlasMain is not Texture2D)
                throw new InvalidOperationException($"Atlas path is occupied by {atlasMain.GetType().Name}: {atlasPath}");
            var meshMain = AssetDatabase.LoadMainAssetAtPath(meshPath);
            if (meshMain != null && meshMain is not Mesh)
                throw new InvalidOperationException($"Mesh path is occupied by {meshMain.GetType().Name}: {meshPath}");

            var existingAtlas = atlasMain as Texture2D;
            var existingMesh = meshMain as Mesh;
            Texture2D atlasBackup = null;
            Mesh meshBackup = null;
            Material materialBackup = null;
            var rendererStates = new List<RendererState>();
            var atlasCreated = false;
            var meshCreated = false;

            try
            {
                atlasBackup = existingAtlas != null ? CopyTextureForRollback(existingAtlas) : null;
                meshBackup = existingMesh != null ? UnityEngine.Object.Instantiate(existingMesh) : null;
                materialBackup = new Material(mat.shader);
                EditorUtility.CopySerialized(mat, materialBackup);
                rendererStates = CaptureRendererStates(mat);

                atlasCreated = existingAtlas == null;
                meshCreated = existingMesh == null;
                var atlas = SaveOrUpdateTexture(atlasPath, preparedAtlas, existingAtlas);
                var mesh = SaveOrUpdateMesh(meshPath, preparedMesh, existingMesh);
                if (atlas == null || mesh == null)
                    throw new InvalidOperationException("AssetDatabase did not return the committed atlas or mesh");

                ApplyToScene(mat, atlas, metadata, mesh, rendererStates,
                    lineCounts, wordCounts, maxLineWidthsEm, textCentersYEm);
                AssetDatabase.SaveAssets();
            }
            catch (Exception commitError)
            {
                try
                {
                    if (existingAtlas != null && atlasBackup != null)
                    {
                        EditorUtility.CopySerialized(atlasBackup, existingAtlas);
                        EditorUtility.SetDirty(existingAtlas);
                    }
                    else if (atlasCreated)
                        AssetDatabase.DeleteAsset(atlasPath);

                    if (existingMesh != null && meshBackup != null)
                    {
                        EditorUtility.CopySerialized(meshBackup, existingMesh);
                        EditorUtility.SetDirty(existingMesh);
                    }
                    else if (meshCreated)
                        AssetDatabase.DeleteAsset(meshPath);

                    if (mat != null && materialBackup != null)
                    {
                        EditorUtility.CopySerialized(materialBackup, mat);
                        EditorUtility.SetDirty(mat);
                    }
                    RestoreRendererStates(rendererStates);
                    AssetDatabase.SaveAssets();
                }
                catch (Exception rollbackError)
                {
                    Debug.LogError($"[Typography] Generation rollback failed: {rollbackError}");
                }

                throw new InvalidOperationException("Failed to commit generated Typography assets; previous assets were restored", commitError);
            }
            finally
            {
                if (atlasBackup != null) UnityEngine.Object.DestroyImmediate(atlasBackup);
                if (meshBackup != null) UnityEngine.Object.DestroyImmediate(meshBackup);
                if (materialBackup != null) UnityEngine.Object.DestroyImmediate(materialBackup);
                if (preparedAtlas != null && !AssetDatabase.Contains(preparedAtlas))
                    UnityEngine.Object.DestroyImmediate(preparedAtlas);
                if (preparedMesh != null && !AssetDatabase.Contains(preparedMesh))
                    UnityEngine.Object.DestroyImmediate(preparedMesh);
            }
        }

        private static Texture2D CopyTextureForRollback(Texture2D source)
        {
            var copy = new Texture2D(1, 1, TextureFormat.RGBA32, false, true);
            try
            {
                EditorUtility.CopySerialized(source, copy);
                return copy;
            }
            catch
            {
                UnityEngine.Object.DestroyImmediate(copy);
                throw;
            }
        }

        private static Texture2D SaveOrUpdateTexture(string assetPath, Texture2D texture, Texture2D existing)
        {
            if (existing != null)
            {
                EditorUtility.CopySerialized(texture, existing);
                EditorUtility.SetDirty(existing);
                UnityEngine.Object.DestroyImmediate(texture);
                return existing;
            }

            AssetDatabase.CreateAsset(texture, assetPath);
            return texture;
        }

        private static List<RendererState> CaptureRendererStates(Material mat)
        {
            var states = new List<RendererState>();
            var materials = new List<Material>();
            foreach (var renderer in UnityEngine.Object.FindObjectsByType<Renderer>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                materials.Clear();
                renderer.GetSharedMaterials(materials);
                var containsMaterial = false;
                for (var i = 0; i < materials.Count; i++)
                {
                    if (materials[i] != mat) continue;
                    containsMaterial = true;
                    break;
                }
                if (!containsMaterial) continue;
                var dedicated = materials.Count == 1 && materials[0] == mat;
                if (renderer is SkinnedMeshRenderer smr)
                {
                    states.Add(new RendererState
                    {
                        Renderer = renderer,
                        SkinnedRenderer = smr,
                        Mesh = smr.sharedMesh,
                        LocalBounds = smr.localBounds,
                        Dedicated = dedicated,
                    });
                    continue;
                }

                var mf = renderer.GetComponent<MeshFilter>();
                states.Add(new RendererState
                {
                    Renderer = renderer,
                    MeshFilter = mf,
                    Mesh = mf != null ? mf.sharedMesh : null,
                    Dedicated = dedicated,
                });
            }
            return states;
        }

        private static void RestoreRendererStates(List<RendererState> states)
        {
            foreach (var state in states)
            {
                if (state.Renderer == null) continue;
                if (state.SkinnedRenderer != null)
                {
                    state.SkinnedRenderer.sharedMesh = state.Mesh;
                    state.SkinnedRenderer.localBounds = state.LocalBounds;
                    EditorUtility.SetDirty(state.SkinnedRenderer);
                    continue;
                }

                if (state.MeshFilter == null) continue;
                state.MeshFilter.sharedMesh = state.Mesh;
                EditorUtility.SetDirty(state.MeshFilter);
            }
        }

        private static void ApplyToScene(Material mat, Texture2D atlas, AtlasMetadata metadata, Mesh mesh,
            List<RendererState> rendererStates, int[] lineCounts, int[] wordCounts,
            float[] maxLineWidthsEm, float[] textCentersYEm)
        {
            mat.SetTexture(FontTexture, atlas);
            MSDFAtlasGenerator.BakeAtlasParams(mat, metadata);
            ApplyLayerTotals(mat, lineCounts, wordCounts, maxLineWidthsEm, textCentersYEm);
            EditorUtility.SetDirty(mat);

            foreach (var state in rendererStates)
            {
                if (state.Renderer == null) continue;
                if (!state.Dedicated)
                {
                    Debug.LogWarning(
                        $"[Typography] Skipped mesh assignment on '{state.Renderer.name}': Typography must use a dedicated Renderer with exactly one material slot.",
                        state.Renderer);
                    continue;
                }
                AssignMeshToRenderer(state, mesh);
            }
        }
        
        private static Mesh SaveOrUpdateMesh(string assetPath, Mesh mesh, Mesh existing)
        {
            mesh.name = System.IO.Path.GetFileNameWithoutExtension(assetPath);
            if (existing != null)
            {
                existing.Clear();
                EditorUtility.CopySerialized(mesh, existing);
                EditorUtility.SetDirty(existing);
                UnityEngine.Object.DestroyImmediate(mesh);
                return existing;
            }
            AssetDatabase.CreateAsset(mesh, assetPath);
            return mesh;
        }

        private static void ApplyLayerTotals(Material mat, int[] lineCounts, int[] wordCounts, float[] maxLineWidthsEm, float[] textCentersYEm)
        {
            for (var i = 0; i < LayerCount; i++)
            {
                var lc = i < lineCounts.Length ? lineCounts[i] : 0;
                var wc = i < wordCounts.Length ? wordCounts[i] : 0;
                var mlw = i < maxLineWidthsEm.Length ? maxLineWidthsEm[i] : 0f;
                var tcy = i < textCentersYEm.Length ? textCentersYEm[i] : 0f;
                mat.SetVector(LayerTotalsIds[i], new Vector4(lc, wc, mlw, tcy));
            }
        }

        private static void AssignMeshToRenderer(RendererState state, Mesh mesh)
        {
            if (state.SkinnedRenderer != null)
            {
                if (state.SkinnedRenderer.sharedMesh != null && state.SkinnedRenderer.sharedMesh != mesh)
                {
                    Debug.LogWarning(
                        $"[Typography] Skipped mesh assignment on '{state.Renderer.name}': its existing mesh is not the generated Typography mesh.",
                        state.Renderer);
                    return;
                }
                state.SkinnedRenderer.sharedMesh = mesh;
                state.SkinnedRenderer.localBounds = mesh.bounds;
                EditorUtility.SetDirty(state.SkinnedRenderer);
                return;
            }
            if (state.MeshFilter == null)
            {
                Debug.LogWarning($"[Typography] Skipped mesh assignment on unsupported Renderer '{state.Renderer.name}'.", state.Renderer);
                return;
            }
            if (state.MeshFilter.sharedMesh != null && state.MeshFilter.sharedMesh != mesh)
            {
                Debug.LogWarning(
                    $"[Typography] Skipped mesh assignment on '{state.Renderer.name}': its existing mesh is not the generated Typography mesh.",
                    state.Renderer);
                return;
            }
            state.MeshFilter.sharedMesh = mesh;
            EditorUtility.SetDirty(state.MeshFilter);
        }

        private static List<List<int>> CollectPerFontCharacters(
            List<LayerGenerationInput> layers, int fontCount)
        {
            var perFontChars = new List<List<int>>(fontCount);
            var perFontSeen = new List<HashSet<int>>(fontCount);
            for (var i = 0; i < fontCount; i++)
            {
                perFontChars.Add(new List<int>());
                perFontSeen.Add(new HashSet<int>());
            }

            foreach (var layer in layers)
            {
                var fontIdx = layer.FontIndex;
                if (fontIdx < 0 || fontIdx >= fontCount) continue;

                foreach (var line in layer.Text.Lines)
                foreach (var element in line.Elements)
                    if (perFontSeen[fontIdx].Add(element.Codepoint))
                        perFontChars[fontIdx].Add(element.Codepoint);
            }

            return perFontChars;
        }

        private static string CaptureInputFingerprint(Material mat)
        {
            var texts = new string[LayerCount];
            var guids = new string[LayerCount];
            var repeaters = new int[LayerCount];
            for (var i = 0; i < LayerCount; i++)
            {
                texts[i] = TypographyTextDrawer.GetText(mat, i) ?? "";
                guids[i] = MaterialFonts.GetLayerFontGuid(mat, i);
                var propertyId = RepeaterCountIds[i];
                repeaters[i] = mat.HasProperty(propertyId) ? mat.GetInt(propertyId) : 0;
            }
            return ComputeInputFingerprint(MaterialFonts.GetFontsTagRaw(mat), texts, guids, repeaters);
        }

        private static string ComputeInputFingerprint(string fontsTag, string[] texts, string[] guids, int[] repeaters)
        {
            var value = new StringBuilder();
            Append(value, fontsTag);
            for (var i = 0; i < LayerCount; i++)
            {
                Append(value, texts[i]);
                Append(value, guids[i]);
                value.Append(repeaters[i]).Append(';');
            }
            return Hash128.Compute(value.ToString()).ToString();
        }

        private static void Append(StringBuilder builder, string value)
        {
            value ??= "";
            builder.Append(value.Length).Append(':').Append(value).Append(';');
        }

        private static int[] BuildPropertyIds(string prefix)
        {
            var ids = new int[LayerCount];
            for (var i = 0; i < ids.Length; i++)
                ids[i] = Shader.PropertyToID(prefix + i);
            return ids;
        }
    }
}

using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Runtime.CompilerServices;
using System.Text;
using UnityEditor;
using UnityEngine;
using Debug = UnityEngine.Debug;

namespace Typography.Editor.Core
{
    public struct GlyphMetrics
    {
        public float AtlasLeft, AtlasBottom, AtlasRight, AtlasTop;
        public float PlaneLeft, PlaneBottom, PlaneRight, PlaneTop;
        public float Advance;
        public bool HasAtlasBounds;
    }

    public struct FontMetrics
    {
        public float LineHeight;
        public float Ascender;
        public float Descender;
    }

    public struct AtlasMetadata
    {
        public int Width, Height;
        public float DistanceRange;
        public Dictionary<int, FontMetrics> PerFontMetrics;
        public Dictionary<(string ch, int fontIdx), GlyphMetrics> Glyphs;
    }

    public static class MSDFAtlasGenerator
    {
        private static readonly int PxRangeId = Shader.PropertyToID("_PxRange");
        private static readonly int FontTextureSizeId = Shader.PropertyToID("_FontTextureSize");
        
        private const double AtlasGenTimeoutSeconds = 180.0;
        private const double ProgressEstimateSeconds = 5.0;


        public static void GenerateAsync(Pipeline.GenPlan plan, int progressId, Action<string, AtlasMetadata> onComplete)
        {
            var atlasGenPath = ResolveAtlasGenPath();
            if (atlasGenPath == null || !File.Exists(atlasGenPath))
            {
                Debug.LogError("msdf-atlas-gen.exe not found");
                Fail();
                return;
            }

            var libraryDir = Path.Combine(Application.dataPath, "..", "Library");
            Directory.CreateDirectory(libraryDir);
            var pngPath = Path.Combine(libraryDir, "typography_atlas_temp.png");
            var jsonPath = Path.Combine(libraryDir, "typography_atlas_temp.json");
            File.Delete(jsonPath);
            File.Delete(pngPath);

            var charsetFiles = new List<string>();
            var args = BuildArguments(plan, libraryDir, pngPath, jsonPath, charsetFiles);
            if (args == null) { Fail(); return; }

            var displayName = string.Join("+", plan.UsedFontIndices.ConvertAll(i => plan.Fonts[i].name));

            void Cleanup()
            {
                foreach (var f in charsetFiles)
                    if (File.Exists(f)) try { File.Delete(f); } catch { }
            }

            RunProcessAsync(atlasGenPath, args, displayName, pngPath, progressId, success =>
            {
                Cleanup();
                if (!success) { Fail(); return; }

                if (!File.Exists(jsonPath))
                {
                    Debug.LogError("msdf-atlas-gen did not produce JSON output");
                    Fail();
                    return;
                }

                var metadata = ParseAtlasJson(jsonPath, plan.UsedFontIndices);
                try { File.Delete(jsonPath); } catch { }
                Debug.Log($"[Typography] Atlas: {metadata.Width}x{metadata.Height}, " +
                          $"distanceRange={metadata.DistanceRange}, {metadata.Glyphs.Count} glyphs");

                BuildAtlasAsset(pngPath, plan.AtlasPath, metadata, progressId, onComplete);
            });
            return;

            void Fail() => onComplete?.Invoke(null, default);
        }

        public static void BakeAtlasParams(Material mat, AtlasMetadata metadata)
        {
            if (mat == null) return;
            mat.SetFloat(PxRangeId, metadata.DistanceRange);
            mat.SetFloat(FontTextureSizeId, metadata.Width);
        }
        
        private static string ThisFilePath([CallerFilePath] string path = null) => path;
        private static string ResolveAtlasGenPath()
        {
            var thisFile = ThisFilePath();
            if (string.IsNullOrEmpty(thisFile)) return null;
            var dir = Path.GetDirectoryName(thisFile);
            if (string.IsNullOrEmpty(dir)) return null;
            var nextTo = Path.Combine(dir, "msdf-atlas-gen.exe");
            return File.Exists(nextTo) ? nextTo : null;
        }

        private static string BuildArguments(Pipeline.GenPlan plan, string libraryDir,
            string pngPath, string jsonPath, List<string> charsetFilesOut)
        {
            var args = new StringBuilder();
            for (var i = 0; i < plan.UsedFontIndices.Count; i++)
            {
                var fontIdx = plan.UsedFontIndices[i];
                var fontPath = ResolveFontPath(plan.Fonts[fontIdx]);
                if (string.IsNullOrEmpty(fontPath)) return null;

                var chars = plan.PerFontChars[fontIdx];
                if (chars == null || chars.Count == 0) continue;

                var charsetPath = Path.Combine(libraryDir, $"typography_charset_{i}.txt");
                var escaped = string.Join("", chars).Replace("\\", @"\\").Replace("\"", "\\\"");
                File.WriteAllText(charsetPath, $"\"{escaped}\"", new UTF8Encoding(false));
                charsetFilesOut.Add(charsetPath);

                if (i > 0) args.Append(" -and");
                args.Append($" -font \"{fontPath}\" -charset \"{charsetPath}\"");
            }

            args.Append(" -type mtsdf -format png -dimensions 4096 4096 -minsize 32 -emrange 0.15 -nokerning -coloringstrategy inktrap -threads 0");
            args.Append($" -imageout \"{pngPath}\" -json \"{jsonPath}\"");
            return args.ToString().TrimStart();
        }

        private static string ResolveFontPath(Font font)
        {
            if (font == null) return null;
            var assetPath = AssetDatabase.GetAssetPath(font);
            if (string.IsNullOrEmpty(assetPath)) return null;
            var fullPath = Path.GetFullPath(assetPath);
            if (File.Exists(fullPath)) return fullPath;
            Debug.LogError($"Font file not found at: {fullPath}");
            return null;
        }

        private static void RunProcessAsync(string exePath, string args, string displayName, string outputPath, int progressId, Action<bool> onDone)
        {
            var startInfo = new ProcessStartInfo
            {
                FileName = exePath,
                Arguments = args,
                UseShellExecute = false,
                RedirectStandardOutput = true,
                RedirectStandardError = true,
                CreateNoWindow = true,
            };

            Process process;
            var stdoutBuf = new StringBuilder();
            var stderrBuf = new StringBuilder();
            var pendingProgress = -1f;
            string pendingDescription = null;
            var pendingLock = new object();

            try
            {
                process = Process.Start(startInfo);
                if (process == null)
                {
                    Debug.LogError("Failed to start msdf-atlas-gen process");
                    onDone(false);
                    return;
                }
                process.OutputDataReceived += (_, e) => { if (e.Data != null) { stdoutBuf.AppendLine(e.Data); HandleLine(e.Data); } };
                process.ErrorDataReceived  += (_, e) => { if (e.Data != null) { stderrBuf.AppendLine(e.Data); HandleLine(e.Data); } };
                process.BeginOutputReadLine();
                process.BeginErrorReadLine();
            }
            catch (Exception e)
            {
                Debug.LogError($"Failed to run msdf-atlas-gen: {e.Message}");
                onDone(false);
                return;
            }

            var startTime = EditorApplication.timeSinceStartup;
            EditorApplication.CallbackFunction tick = null;
            tick = () =>
            {
                var elapsed = EditorApplication.timeSinceStartup - startTime;
                float progress; string description;
                lock (pendingLock)
                {
                    if (pendingProgress >= 0f)
                    {
                        // Map external [0..1] into the parent task's [0..0.9] band so 0.9..1.0
                        // remains for the Unity-side BuildAtlasAsset / Bake / Apply phases.
                        progress = pendingProgress * 0.9f;
                        description = pendingDescription != null
                            ? $"{pendingDescription} ({displayName}, {elapsed:F1}s)"
                            : $"Generating MTSDF Atlas: {displayName} ({elapsed:F1}s)";
                    }
                    else
                    {
                        progress = Mathf.Clamp01((float)(elapsed / ProgressEstimateSeconds)) * 0.6f;
                        description = $"Generating MTSDF Atlas: {displayName} ({elapsed:F1}s)";
                    }
                }
                Progress.Report(progressId, progress, description);

                if (Progress.GetStatus(progressId) == Progress.Status.Canceled)
                {
                    EditorApplication.update -= tick;
                    try { if (!process.HasExited) process.Kill(); } catch { }
                    process.Dispose();
                    Debug.LogWarning("[Typography] Atlas generation cancelled");
                    onDone(false);
                    return;
                }

                if (process.HasExited)
                {
                    EditorApplication.update -= tick;
                    var ok = process.ExitCode == 0 && File.Exists(outputPath);
                    if (!ok)
                    {
                        Debug.LogError($"msdf-atlas-gen failed. Exit code: {process.ExitCode}");
                        var stdout = stdoutBuf.ToString();
                        var stderr = stderrBuf.ToString();
                        if (!string.IsNullOrEmpty(stdout)) Debug.Log($"Output: {stdout}");
                        if (!string.IsNullOrEmpty(stderr)) Debug.LogError($"Error: {stderr}");
                    }
                    process.Dispose();
                    onDone(ok);
                    return;
                }

                if (!(elapsed > AtlasGenTimeoutSeconds))
                    return;

                EditorApplication.update -= tick;
                try { process.Kill(); } catch { }
                process.Dispose();
                Debug.LogError("msdf-atlas-gen timed out");
                onDone(false);
            };

            EditorApplication.update += tick;
            return;

            void HandleLine(string line)
            {
                if (line == null) return;
                if (!line.StartsWith("PROGRESS:", StringComparison.Ordinal)) return;

                var rest = line[9..].Trim();
                var sp = rest.IndexOf(' ');
                var token = sp > 0 ? rest[..sp] : rest;
                if (!float.TryParse(token, System.Globalization.NumberStyles.Float,
                        System.Globalization.CultureInfo.InvariantCulture, out var p)) return;

                var desc = sp > 0 ? rest[(sp + 1)..] : null;
                lock (pendingLock)
                {
                    pendingProgress = Mathf.Clamp01(p);
                    pendingDescription = desc;
                }
            }
        }
        
        // PNG → Texture2D → BC7 compress (Unity native ISPC encoder, ~1s for 4096²) → .asset.
        // bc7enc inside msdf-atlas-gen was 3-10x slower; Unity's encoder pays back the
        // ~1s main-thread block with a much shorter overall wall-clock.
        private static void BuildAtlasAsset(string tempPngFullPath, string assetPath,
            AtlasMetadata metadata, int progressId, Action<string, AtlasMetadata> onComplete)
        {
            Progress.Report(progressId, 0.92f, "Loading PNG atlas...");
            AssetPaths.EnsureDirectoryExists(assetPath);

            byte[] pngBytes;
            try { pngBytes = File.ReadAllBytes(tempPngFullPath); }
            catch (Exception e) { Debug.LogError($"[Typography] Failed to read temp PNG: {e.Message}"); Fail(); return; }

            // linearColor=true — MTSDF distance fields are not sRGB.
            var tex = new Texture2D(2, 2, TextureFormat.RGBA32, false, true);
            if (!tex.LoadImage(pngBytes))
            {
                Debug.LogError("[Typography] PNG decode failed");
                UnityEngine.Object.DestroyImmediate(tex);
                Fail();
                return;
            }

            Progress.Report(progressId, 0.94f, "Compressing BC7...");
            EditorUtility.CompressTexture(tex, TextureFormat.BC7, TextureCompressionQuality.Best);
            tex.Apply(false, true);
            tex.name = "atlas";
            tex.filterMode = FilterMode.Bilinear;
            tex.wrapMode = TextureWrapMode.Clamp;
            tex.anisoLevel = 0;

            Progress.Report(progressId, 0.96f, "Saving atlas asset...");
            var existing = AssetDatabase.LoadAssetAtPath<Texture2D>(assetPath);
            if (existing != null)
            {
                EditorUtility.CopySerialized(tex, existing);
                UnityEngine.Object.DestroyImmediate(tex);
            }
            else
            {
                AssetDatabase.CreateAsset(tex, assetPath);
            }

            try { File.Delete(tempPngFullPath); } catch { }

            onComplete?.Invoke(assetPath, metadata);
            return;

            void Fail() { onComplete?.Invoke(null, default); }
        }

        private static AtlasMetadata ParseAtlasJson(string jsonPath, List<int> usedFontIndices)
        {
            var json = File.ReadAllText(jsonPath);
            var dto = JsonUtility.FromJson<AtlasJsonDto>(json);

            var metadata = new AtlasMetadata
            {
                PerFontMetrics = new Dictionary<int, FontMetrics>(),
                Glyphs = new Dictionary<(string ch, int fontIdx), GlyphMetrics>(),
            };

            if (dto?.atlas != null)
            {
                metadata.Width = dto.atlas.width;
                metadata.Height = dto.atlas.height;
                metadata.DistanceRange = dto.atlas.distanceRange;
            }

            if (dto?.variants is { Length: > 0 })
            {
                for (var variantIdx = 0; variantIdx < dto.variants.Length; variantIdx++)
                {
                    if (usedFontIndices == null || variantIdx >= usedFontIndices.Count) break;
                    var extFontIdx = usedFontIndices[variantIdx];
                    var variant = dto.variants[variantIdx];
                    if (variant == null) continue;

                    if (variant.metrics != null)
                        metadata.PerFontMetrics[extFontIdx] = ToFontMetrics(variant.metrics);
                    if (variant.glyphs != null)
                        IngestGlyphs(variant.glyphs, extFontIdx, metadata.Glyphs);
                }
            }
            else
            {
                var extFontIdx = usedFontIndices is { Count: > 0 } ? usedFontIndices[0] : 0;
                if (dto?.metrics != null)
                    metadata.PerFontMetrics[extFontIdx] = ToFontMetrics(dto.metrics);
                if (dto?.glyphs != null)
                    IngestGlyphs(dto.glyphs, extFontIdx, metadata.Glyphs);
            }

            return metadata;
        }

        private static FontMetrics ToFontMetrics(FontMetricsDto src) => new()
        {
            LineHeight = src.lineHeight,
            Ascender = src.ascender,
            Descender = src.descender,
        };

        private static void IngestGlyphs(GlyphDto[] src, int extFontIdx, Dictionary<(string ch, int fontIdx), GlyphMetrics> dst)
        {
            foreach (var g in src)
            {
                if (g is not { unicode: > 0 }) continue;
                var glyph = new GlyphMetrics { Advance = g.advance };
                if (g.atlasBounds != null)
                {
                    glyph.AtlasLeft = g.atlasBounds.left;
                    glyph.AtlasBottom = g.atlasBounds.bottom;
                    glyph.AtlasRight = g.atlasBounds.right;
                    glyph.AtlasTop = g.atlasBounds.top;
                    glyph.HasAtlasBounds = true;
                }
                if (g.planeBounds != null)
                {
                    glyph.PlaneLeft = g.planeBounds.left;
                    glyph.PlaneBottom = g.planeBounds.bottom;
                    glyph.PlaneRight = g.planeBounds.right;
                    glyph.PlaneTop = g.planeBounds.top;
                }
                dst[(char.ConvertFromUtf32(g.unicode), extFontIdx)] = glyph;
            }
        }

#pragma warning disable 0649
        [Serializable] private class AtlasJsonDto
        {
            public AtlasInfoDto atlas;
            public FontMetricsDto metrics;
            public GlyphDto[] glyphs;
            public VariantDto[] variants;
        }

        [Serializable] private class AtlasInfoDto
        {
            public string type;
            public float distanceRange;
            public float size;
            public int width;
            public int height;
            public string yOrigin;
        }

        [Serializable] private class FontMetricsDto
        {
            public float lineHeight;
            public float ascender;
            public float descender;
            public float underlineY;
            public float underlineThickness;
        }

        [Serializable] private class VariantDto
        {
            public string name;
            public FontMetricsDto metrics;
            public GlyphDto[] glyphs;
        }

        [Serializable] private class GlyphDto
        {
            public int unicode;
            public float advance;
            public BoundsDto planeBounds;
            public BoundsDto atlasBounds;
        }

        [Serializable] private class BoundsDto
        {
            public float left;
            public float bottom;
            public float right;
            public float top;
        }

#pragma warning restore 0649
    }
}

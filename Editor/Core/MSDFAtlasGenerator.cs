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
        public float DistanceRangeMiddle;
        public float EmSize;
        public Dictionary<int, FontMetrics> PerFontMetrics;
        public Dictionary<(int codepoint, int fontIdx), GlyphMetrics> Glyphs;
    }

    [InitializeOnLoad]
    public static class MSDFAtlasGenerator
    {
        private static readonly int MtsdfParamsId = Shader.PropertyToID("_MTSDFParams");
        
        private const double AtlasGenTimeoutSeconds = 180.0;
        private const double ProgressEstimateSeconds = 10.0;
        private const double ProgressReportIntervalSeconds = 0.1;
        private static readonly HashSet<Action> ActiveJobCancellations = new();

        public sealed class PreparedAtlas
        {
            public Texture2D Texture;
            public AtlasMetadata Metadata;
        }

        static MSDFAtlasGenerator()
        {
            AssemblyReloadEvents.beforeAssemblyReload += CancelActiveJobs;
            EditorApplication.quitting += CancelActiveJobs;
        }

        public static void GenerateAsync(Pipeline.GenPlan plan, int progressId, Action<PreparedAtlas> onComplete)
        {
            var charsetFiles = new List<string>(plan.UsedFontIndices.Count);
            string tempDir = null;
            string pngPath = null;
            string jsonPath = null;
            var completed = false;

            try
            {
                if (Application.platform != RuntimePlatform.WindowsEditor)
                {
                    Debug.LogError("[Typography] Atlas generation requires the Windows Editor: " +
                                   "the bundled msdf-atlas-gen is a Windows executable.");
                    Complete(null);
                    return;
                }

                var atlasGenPath = ResolveAtlasGenPath();
                if (atlasGenPath == null || !File.Exists(atlasGenPath))
                {
                    Debug.LogError("msdf-atlas-gen.exe not found");
                    Complete(null);
                    return;
                }

                var libraryDir = Path.Combine(Application.dataPath, "..", "Library");
                tempDir = Path.Combine(libraryDir, "Typography", Guid.NewGuid().ToString("N"));
                Directory.CreateDirectory(tempDir);
                pngPath = Path.Combine(tempDir, "atlas.png");
                jsonPath = Path.Combine(tempDir, "atlas.json");

                var args = BuildArguments(plan, tempDir, pngPath, jsonPath, charsetFiles);
                if (args == null)
                {
                    Complete(null);
                    return;
                }

                var displayName = string.Join("+", plan.UsedFontIndices.ConvertAll(i => plan.Fonts[i].name));

                RunProcessAsync(atlasGenPath, args, displayName, pngPath, progressId, success =>
                {
                    try
                    {
                        if (!success)
                        {
                            Complete(null);
                            return;
                        }

                        if (!File.Exists(jsonPath))
                        {
                            Debug.LogError("msdf-atlas-gen did not produce JSON output");
                            Complete(null);
                            return;
                        }

                        var metadata = ParseAtlasJson(jsonPath, plan.UsedFontIndices);
                        Debug.Log($"[Typography] Atlas: {metadata.Width}x{metadata.Height}, " +
                                  $"size={metadata.EmSize}, distanceRange={metadata.DistanceRange}, " +
                                  $"distanceRangeMiddle={metadata.DistanceRangeMiddle}, " +
                                  $"{metadata.Glyphs.Count} glyphs");

                        var texture = BuildAtlasTexture(pngPath, progressId);
                        Complete(texture == null
                            ? null
                            : new PreparedAtlas { Texture = texture, Metadata = metadata });
                    }
                    catch (Exception e)
                    {
                        Debug.LogError($"[Typography] Failed to build atlas: {e}");
                        Complete(null);
                    }
                });
            }
            catch (Exception e)
            {
                Debug.LogError($"[Typography] Failed to prepare atlas generation: {e}");
                Complete(null);
            }

            void Complete(PreparedAtlas prepared)
            {
                if (completed) return;
                completed = true;

                foreach (var f in charsetFiles)
                    DeleteIfPresent(f);
                DeleteIfPresent(jsonPath);
                DeleteIfPresent(pngPath);
                DeleteDirectoryIfPresent(tempDir);

                try
                {
                    onComplete?.Invoke(prepared);
                }
                catch (Exception e)
                {
                    Debug.LogError($"[Typography] Atlas completion callback failed: {e}");
                    if (prepared?.Texture != null && !AssetDatabase.Contains(prepared.Texture))
                        UnityEngine.Object.DestroyImmediate(prepared.Texture);
                }
            }

            void DeleteIfPresent(string path)
            {
                if (string.IsNullOrEmpty(path) || !File.Exists(path)) return;
                try { File.Delete(path); }
                catch (Exception e) { Debug.LogWarning($"[Typography] Failed to delete temp file '{path}': {e.Message}"); }
            }

            void DeleteDirectoryIfPresent(string path)
            {
                if (string.IsNullOrEmpty(path) || !Directory.Exists(path)) return;
                try { Directory.Delete(path, true); }
                catch (Exception e) { Debug.LogWarning($"[Typography] Failed to delete temp directory '{path}': {e.Message}"); }
            }
        }

        private static void CancelActiveJobs()
        {
            foreach (var cancel in new List<Action>(ActiveJobCancellations))
            {
                try { cancel(); }
                catch (Exception e) { Debug.LogWarning($"[Typography] Failed to stop atlas process: {e.Message}"); }
            }
            ActiveJobCancellations.Clear();
        }

        public static void BakeAtlasParams(Material mat, AtlasMetadata metadata)
        {
            if (mat == null) return;
            if (metadata.EmSize <= 0f || metadata.Width <= 0)
                throw new InvalidOperationException("Atlas metadata has an invalid em size or texture width");

            var inverseEmSize = 1f / metadata.EmSize;
            var inverseTextureWidth = 1f / metadata.Width;
            mat.SetVector(MtsdfParamsId, new Vector4(
                metadata.DistanceRange * inverseEmSize,
                metadata.DistanceRangeMiddle * inverseEmSize,
                metadata.EmSize * inverseTextureWidth,
                metadata.DistanceRange * inverseTextureWidth));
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
                var escaped = BuildEscapedCharset(chars);
                File.WriteAllText(charsetPath, $"\"{escaped}\"", new UTF8Encoding(false));
                charsetFilesOut.Add(charsetPath);

                if (i > 0) args.Append(" -and");
                args.Append($" -font \"{fontPath}\" -charset \"{charsetPath}\"");
            }

            args.Append(" -type mtsdf -format png -dimensions 4096 4096 -minsize 32");
            args.Append(" -aemrange -0.2 0.05 -empadding 0.1");
            args.Append(" -nokerning -coloringstrategy inktrap -threads 0");
            args.Append($" -imageout \"{pngPath}\" -json \"{jsonPath}\"");
            return args.ToString().TrimStart();
        }

        private static string BuildEscapedCharset(List<int> codepoints)
        {
            var result = new StringBuilder(codepoints.Count + 2);
            foreach (var codepoint in codepoints)
            {
                if (codepoint == '\\')
                {
                    result.Append("\\\\");
                    continue;
                }
                if (codepoint == '"')
                {
                    result.Append("\\\"");
                    continue;
                }
                if (codepoint <= char.MaxValue)
                {
                    result.Append((char)codepoint);
                    continue;
                }

                var value = codepoint - 0x10000;
                result.Append((char)((value >> 10) + 0xD800));
                result.Append((char)((value & 0x3FF) + 0xDC00));
            }
            return result.ToString();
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

            Process process = null;
            var stdoutBuf = new StringBuilder();
            var stderrBuf = new StringBuilder();
            var outputLock = new object();

            try
            {
                process = Process.Start(startInfo);
                if (process == null)
                {
                    Debug.LogError("Failed to start msdf-atlas-gen process");
                    onDone(false);
                    return;
                }
                process.OutputDataReceived += (_, e) =>
                {
                    if (e.Data == null) return;
                    lock (outputLock) stdoutBuf.AppendLine(e.Data);
                };
                process.ErrorDataReceived += (_, e) =>
                {
                    if (e.Data == null) return;
                    lock (outputLock) stderrBuf.AppendLine(e.Data);
                };
                process.BeginOutputReadLine();
                process.BeginErrorReadLine();
            }
            catch (Exception e)
            {
                Debug.LogError($"Failed to run msdf-atlas-gen: {e.Message}");
                TerminateAndDispose(process);
                onDone(false);
                return;
            }

            var startTime = EditorApplication.timeSinceStartup;
            var nextProgressReportTime = startTime;
            var finished = false;
            Action cancelJob = null;
            EditorApplication.CallbackFunction tick = null;
            tick = () =>
            {
                try
                {
                    var now = EditorApplication.timeSinceStartup;
                    var elapsed = now - startTime;
                    if (now >= nextProgressReportTime)
                    {
                        var progress = Mathf.Clamp01((float)(elapsed / ProgressEstimateSeconds)) * 0.9f;
                        Progress.Report(progressId, progress,
                            $"Generating MTSDF Atlas: {displayName} ({elapsed:F1}s)");
                        nextProgressReportTime = now + ProgressReportIntervalSeconds;
                    }

                    if (Progress.GetStatus(progressId) == Progress.Status.Canceled)
                    {
                        Debug.LogWarning("[Typography] Atlas generation cancelled");
                        Finish(false, true);
                        return;
                    }

                    if (process.HasExited)
                    {
                        // Flush asynchronous OutputDataReceived/ErrorDataReceived handlers.
                        process.WaitForExit();
                        var ok = process.ExitCode == 0 && File.Exists(outputPath);
                        if (!ok)
                        {
                            Debug.LogError($"msdf-atlas-gen failed. Exit code: {process.ExitCode}");
                            string stdout; string stderr;
                            lock (outputLock)
                            {
                                stdout = stdoutBuf.ToString();
                                stderr = stderrBuf.ToString();
                            }
                            if (!string.IsNullOrEmpty(stdout)) Debug.Log($"Output: {stdout}");
                            if (!string.IsNullOrEmpty(stderr)) Debug.LogError($"Error: {stderr}");
                        }
                        Finish(ok, false);
                        return;
                    }

                    if (!(elapsed > AtlasGenTimeoutSeconds))
                        return;

                    Debug.LogError("msdf-atlas-gen timed out");
                    Finish(false, true);
                }
                catch (Exception e)
                {
                    Debug.LogError($"[Typography] Atlas process monitoring failed: {e}");
                    Finish(false, true);
                }
            };

            EditorApplication.update += tick;
            cancelJob = () => Finish(false, true);
            ActiveJobCancellations.Add(cancelJob);
            return;

            void Finish(bool success, bool terminate)
            {
                if (finished) return;
                finished = true;
                if (tick != null) EditorApplication.update -= tick;
                if (cancelJob != null) ActiveJobCancellations.Remove(cancelJob);
                if (terminate)
                {
                    TerminateAndDispose(process);
                }
                else
                {
                    try { process?.Dispose(); }
                    catch { }
                }
                onDone?.Invoke(success);
            }
        }

        private static void TerminateAndDispose(Process process)
        {
            if (process == null) return;
            try
            {
                if (!process.HasExited)
                {
                    process.Kill();
                    if (!process.WaitForExit(2000))
                        Debug.LogWarning("[Typography] msdf-atlas-gen did not exit within 2 seconds after Kill");
                }
                else
                {
                    // Also waits for redirected asynchronous output handlers.
                    process.WaitForExit();
                }
            }
            catch (Exception e)
            {
                Debug.LogWarning($"[Typography] Failed to terminate msdf-atlas-gen: {e.Message}");
            }
            finally
            {
                try { process.Dispose(); }
                catch { }
            }
        }
        
        // PNG → in-memory Texture2D → BC7 compress (Unity native ISPC encoder, ~1s for 4096²).
        // bc7enc inside msdf-atlas-gen was 3-10x slower; Unity's encoder pays back the
        // ~1s main-thread block with a much shorter overall wall-clock.
        private static Texture2D BuildAtlasTexture(string tempPngFullPath, int progressId)
        {
            Progress.Report(progressId, 0.92f, "Loading PNG atlas...");

            byte[] pngBytes;
            try { pngBytes = File.ReadAllBytes(tempPngFullPath); }
            catch (Exception e) { Debug.LogError($"[Typography] Failed to read temp PNG: {e.Message}"); return null; }

            // linearColor=true — MTSDF distance fields are not sRGB.
            var tex = new Texture2D(2, 2, TextureFormat.RGBA32, false, true);
            if (!tex.LoadImage(pngBytes))
            {
                Debug.LogError("[Typography] PNG decode failed");
                UnityEngine.Object.DestroyImmediate(tex);
                return null;
            }

            Progress.Report(progressId, 0.94f, "Compressing BC7...");
            EditorUtility.CompressTexture(tex, TextureFormat.BC7, TextureCompressionQuality.Best);
            tex.Apply(false, true);
            tex.name = "atlas";
            tex.filterMode = FilterMode.Bilinear;
            tex.wrapMode = TextureWrapMode.Clamp;
            tex.anisoLevel = 0;

            Progress.Report(progressId, 0.96f, "Atlas prepared");
            return tex;
        }

        private static AtlasMetadata ParseAtlasJson(string jsonPath, List<int> usedFontIndices)
        {
            var json = File.ReadAllText(jsonPath);
            var dto = JsonUtility.FromJson<AtlasJsonDto>(json);
            var glyphCapacity = CountGlyphs(dto, usedFontIndices);

            var metadata = new AtlasMetadata
            {
                PerFontMetrics = new Dictionary<int, FontMetrics>(usedFontIndices?.Count ?? 0),
                Glyphs = new Dictionary<(int codepoint, int fontIdx), GlyphMetrics>(glyphCapacity),
            };

            if (dto?.atlas != null)
            {
                if (!string.IsNullOrEmpty(dto.atlas.yOrigin)
                    && !dto.atlas.yOrigin.Equals("bottom", StringComparison.OrdinalIgnoreCase))
                    throw new InvalidOperationException(
                        $"msdf-atlas-gen reported yOrigin='{dto.atlas.yOrigin}', expected 'bottom'.");

                metadata.Width = dto.atlas.width;
                metadata.Height = dto.atlas.height;
                metadata.DistanceRange = dto.atlas.distanceRange;
                metadata.DistanceRangeMiddle = dto.atlas.distanceRangeMiddle;
                metadata.EmSize = dto.atlas.size;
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

        private static int CountGlyphs(AtlasJsonDto dto, List<int> usedFontIndices)
        {
            if (dto?.variants is not { Length: > 0 })
                return dto?.glyphs?.Length ?? 0;

            var count = 0;
            var variantCount = usedFontIndices == null
                ? 0
                : Mathf.Min(dto.variants.Length, usedFontIndices.Count);
            for (var i = 0; i < variantCount; i++)
                count += dto.variants[i]?.glyphs?.Length ?? 0;
            return count;
        }

        private static FontMetrics ToFontMetrics(FontMetricsDto src) => new()
        {
            LineHeight = src.lineHeight,
            Ascender = src.ascender,
            Descender = src.descender,
        };

        private static void IngestGlyphs(GlyphDto[] src, int extFontIdx, Dictionary<(int codepoint, int fontIdx), GlyphMetrics> dst)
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
                dst[(g.unicode, extFontIdx)] = glyph;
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
            public float distanceRangeMiddle;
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

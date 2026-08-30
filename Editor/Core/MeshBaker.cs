using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using Unity.Collections;
using UnityEngine;
using UnityEngine.Rendering;

namespace Typography.Editor.Core
{
    public static class MeshBaker
    {
        private const float TextGlyphScale = 0.1f;
        private const float DefaultLineHeightEm = 1.2f;
        private const float DefaultAscenderEm = 0.8f;
        private const float DefaultDescenderEm = -0.2f;
        private const float CullingBoundsSize = 1_000_000f;
        private const float LineIdxRange = 256f;
        private const float WordIdxRange = 256f;

        private static readonly VertexAttributeDescriptor[] VertexLayout =
        {
            new(VertexAttribute.Position, VertexAttributeFormat.Float16, 4),
            new(VertexAttribute.Normal, VertexAttributeFormat.Float16, 4),
            new(VertexAttribute.Tangent, VertexAttributeFormat.Float32, 4),
            new(VertexAttribute.Color, VertexAttributeFormat.UNorm8, 4),
            new(VertexAttribute.TexCoord0, VertexAttributeFormat.Float16, 4),
            new(VertexAttribute.TexCoord1, VertexAttributeFormat.Float32, 2),
        };

        [StructLayout(LayoutKind.Sequential)]
        private struct PackedVertex
        {
            public ushort posX, posY, posZ, posW;
            public ushort nrmX, nrmY, nrmZ, nrmW;
            public float tanX, tanY, tanZ, tanW;
            public uint color;
            public ushort uvX, uvY, uvZ, uvW;
            public float lineCharUnits, lineWordUnits;
        }

        private struct BakedGlyph
        {
            public GlyphMetrics Metrics;
            public float CumAdvance;
            public float EmY;
            public float LineWidth;
            public float WordCenterX;
            public float WordPathCenterT;
            public float LineCenterX;
            public float LineCenterY;
            public float LinePathCenterT;
            public float FontCenterY;
            public int LineIndex;
            public int WordIndex;
            public int CharPosition;
            public int CharCount;
            public int LocalCharIndex;
            public int LocalCharCount;
            public int LocalWordIndex;
            public int LocalWordCount;
        }

        private struct ResolvedElement
        {
            public GlyphMetrics Metrics;
            public float Advance;
            public bool Drawable;
        }

        private sealed class BakedLayer
        {
            public readonly List<BakedGlyph> Glyphs;
            public int RepeaterCount;
            public int LineCount;
            public int WordCount;
            public float MaxLineWidth;
            public float TextBlockCenterY;

            public BakedLayer(int capacity)
            {
                Glyphs = new List<BakedGlyph>(capacity);
            }
        }

        private static ushort F16(float value) => Mathf.FloatToHalf(value);

        private static uint PackColor(byte r, byte g, byte b, byte a)
            => r | ((uint)g << 8) | ((uint)b << 16) | ((uint)a << 24);

        // Float32 represents every 24-bit integer exactly, so the third byte can
        // carry a quantized path center without adding another vertex attribute.
        private static float PackByteTriplet(int low, int middle, int high)
            => Mathf.Min(low, 255)
             + Mathf.Min(middle, 255) * 256f
             + Mathf.Min(high, 255) * 65536f;

        private static int QuantizeUnit(float value)
            => Mathf.RoundToInt(Mathf.Clamp01(value) * 255f);

        public static (Mesh mesh, int[] lineCounts, int[] wordCounts, float[] maxLineWidthsEm, float[] textBlockCentersYEm)
            BakeText(List<Pipeline.LayerGenerationInput> inputs, AtlasMetadata atlas)
        {
            var layers = new BakedLayer[inputs.Count];
            var lineCounts = new int[inputs.Count];
            var wordCounts = new int[inputs.Count];
            var maxLineWidthsEm = new float[inputs.Count];
            var textBlockCentersYEm = new float[inputs.Count];
            var totalQuads = 0;

            for (var i = 0; i < inputs.Count; i++)
            {
                var layer = BuildLayer(inputs[i], atlas);
                layers[i] = layer;
                lineCounts[i] = layer.LineCount;
                wordCounts[i] = layer.WordCount;
                maxLineWidthsEm[i] = layer.MaxLineWidth;
                textBlockCentersYEm[i] = layer.TextBlockCenterY;
                totalQuads += layer.Glyphs.Count * layer.RepeaterCount;
            }

            var mesh = BuildMesh(layers, totalQuads, atlas.Width, atlas.Height);
            return (mesh, lineCounts, wordCounts, maxLineWidthsEm, textBlockCentersYEm);
        }

        private static BakedLayer BuildLayer(Pipeline.LayerGenerationInput input, AtlasMetadata atlas)
        {
            var result = new BakedLayer(input.Text.ElementCount) { RepeaterCount = input.RepeaterCount };
            var metrics = ResolveFontMetrics(atlas, input.FontIndex);
            var lineHeight = metrics.LineHeight > 0f ? metrics.LineHeight : DefaultLineHeightEm;
            var fontCenterY = (metrics.Ascender + metrics.Descender) * 0.5f;
            if (input.Text.LineCount > 0)
            {
                var lastBaselineY = -(input.Text.LineCount - 1) * lineHeight;
                result.TextBlockCenterY = (metrics.Ascender + lastBaselineY + metrics.Descender) * 0.5f;
            }
            var resolvedElements = new ResolvedElement[input.Text.ElementCount];

            var emY = 0f;
            var globalCharPosition = 0;
            var globalWordIndex = 0;
            for (var lineIndex = 0; lineIndex < input.Text.Lines.Count; lineIndex++)
            {
                var line = input.Text.Lines[lineIndex];
                var lineWidth = 0f;
                for (var elementIndex = 0; elementIndex < line.Elements.Count; elementIndex++)
                {
                    var resolved = ResolveElement(line.Elements[elementIndex].Codepoint, input.FontIndex, atlas.Glyphs);
                    resolvedElements[elementIndex] = resolved;
                    lineWidth += resolved.Advance;
                }
                result.MaxLineWidth = Mathf.Max(result.MaxLineWidth, lineWidth);

                var lineStart = result.Glyphs.Count;
                var lineMin = float.MaxValue;
                var lineMax = float.MinValue;
                var wordStart = lineStart;
                var wordMin = float.MaxValue;
                var wordMax = float.MinValue;
                var currentWord = line.Elements.Count > 0 ? line.Elements[0].WordIdx : -1;
                var cumulativeAdvance = 0f;

                for (var elementIndex = 0; elementIndex < line.Elements.Count; elementIndex++)
                {
                    var element = line.Elements[elementIndex];
                    var resolved = resolvedElements[elementIndex];
                    if (element.WordIdx != currentWord)
                    {
                        AssignWordCenter(result.Glyphs, wordStart, result.Glyphs.Count, wordMin, wordMax);
                        currentWord = element.WordIdx;
                        wordStart = result.Glyphs.Count;
                        wordMin = float.MaxValue;
                        wordMax = float.MinValue;
                    }

                    if (resolved.Drawable)
                    {
                        var glyph = resolved.Metrics;
                        var xLeft = (cumulativeAdvance + glyph.PlaneLeft) * TextGlyphScale;
                        var xRight = (cumulativeAdvance + glyph.PlaneRight) * TextGlyphScale;
                        wordMin = Mathf.Min(wordMin, xLeft);
                        wordMax = Mathf.Max(wordMax, xRight);
                        lineMin = Mathf.Min(lineMin, xLeft);
                        lineMax = Mathf.Max(lineMax, xRight);
                        result.Glyphs.Add(new BakedGlyph
                        {
                            Metrics = glyph,
                            CumAdvance = cumulativeAdvance,
                            EmY = emY,
                            LineWidth = lineWidth,
                            LineIndex = lineIndex,
                            WordIndex = globalWordIndex + element.WordIdx,
                            CharPosition = globalCharPosition,
                            CharCount = input.Text.ElementCount,
                            LocalCharIndex = elementIndex,
                            LocalCharCount = line.Elements.Count,
                            LocalWordIndex = element.WordIdx,
                            LocalWordCount = line.WordCount,
                            FontCenterY = fontCenterY,
                        });
                    }
                    else if (element.Codepoint != ' ')
                    {
                        Debug.LogWarning($"[Typography] Missing glyph '{char.ConvertFromUtf32(element.Codepoint)}' (U+{element.Codepoint:X4}) in fontIdx={input.FontIndex}.");
                    }

                    cumulativeAdvance += resolved.Advance;
                    globalCharPosition++;
                }

                AssignWordCenter(result.Glyphs, wordStart, result.Glyphs.Count, wordMin, wordMax);
                var lineCenterX = lineMin <= lineMax ? (lineMin + lineMax) * 0.5f : 0f;
                var lineCenterY = emY + (metrics.Ascender + metrics.Descender) * 0.5f;
                var linePathCenterT = CalculatePathCenter(result.Glyphs, lineStart, result.Glyphs.Count);
                for (var i = lineStart; i < result.Glyphs.Count; i++)
                {
                    var glyph = result.Glyphs[i];
                    glyph.LineCenterX = lineCenterX;
                    glyph.LineCenterY = lineCenterY;
                    glyph.LinePathCenterT = linePathCenterT;
                    result.Glyphs[i] = glyph;
                }

                globalWordIndex += line.WordCount;
                emY -= lineHeight;
            }

            result.LineCount = Mathf.Min(input.Text.LineCount, 255);
            result.WordCount = Mathf.Min(globalWordIndex, 255);
            return result;
        }

        private static void AssignWordCenter(List<BakedGlyph> glyphs, int start, int end, float min, float max)
        {
            if (start >= end || min > max) return;
            var center = (min + max) * 0.5f;
            var pathCenterT = CalculatePathCenter(glyphs, start, end);
            for (var i = start; i < end; i++)
            {
                var glyph = glyphs[i];
                glyph.WordCenterX = center;
                glyph.WordPathCenterT = pathCenterT;
                glyphs[i] = glyph;
            }
        }

        private static float CalculatePathCenter(List<BakedGlyph> glyphs, int start, int end)
        {
            if (start >= end) return 0f;
            var charCount = Mathf.Max(glyphs[start].CharCount, 1);
            return (glyphs[start].CharPosition + glyphs[end - 1].CharPosition) * 0.5f / charCount;
        }

        private static void EmitGlyphCopy(NativeArray<PackedVertex> vertices,
            ref int quadIndex, BakedGlyph baked, int layerIndex, int copyIndex, int atlasWidth, int atlasHeight)
        {
            var glyph = baked.Metrics;
            var atlasU = glyph.AtlasLeft / atlasWidth;
            var atlasV = glyph.AtlasBottom / atlasHeight;
            var atlasWidthUv = (glyph.AtlasRight - glyph.AtlasLeft) / atlasWidth;
            var atlasHeightUv = (glyph.AtlasTop - glyph.AtlasBottom) / atlasHeight;
            var xLeft = (baked.CumAdvance + glyph.PlaneLeft) * TextGlyphScale;
            var xRight = (baked.CumAdvance + glyph.PlaneRight) * TextGlyphScale;
            var yBottom = (baked.EmY + glyph.PlaneBottom) * TextGlyphScale;
            var yTop = (baked.EmY + glyph.PlaneTop) * TextGlyphScale;
            var centerX = (xLeft + xRight) * 0.5f;
            var centerY = (yBottom + yTop) * 0.5f;
            var centerXHalf = F16(centerX);
            var centerYHalf = F16(centerY);
            var xLeftHalf = F16(xLeft);
            var xRightHalf = F16(xRight);
            var yBottomHalf = F16(yBottom);
            var yTopHalf = F16(yTop);
            var normalX = F16((baked.LineIndex + 0.5f) / LineIdxRange);
            var normalY = F16((baked.WordIndex + 0.5f) / WordIdxRange);
            var normalZ = F16(baked.LineWidth);
            var normalW = F16(baked.FontCenterY);
            var cumulativeHalf = F16(baked.CumAdvance * TextGlyphScale);
            var wordCenterHalf = F16(baked.WordCenterX);
            var lineCenterXHalf = F16(baked.LineCenterX);
            var lineCenterYHalf = F16(baked.LineCenterY);
            var baseV0 = new PackedVertex
            {
                posX = xLeftHalf, posY = yBottomHalf, posZ = centerXHalf, posW = centerYHalf,
                nrmX = normalX, nrmY = normalY, nrmZ = normalZ, nrmW = normalW,
                tanX = atlasU, tanY = atlasV,
                tanZ = atlasWidthUv, tanW = atlasHeightUv,
                uvX = cumulativeHalf, uvY = wordCenterHalf, uvZ = lineCenterXHalf, uvW = lineCenterYHalf,
                lineCharUnits = PackByteTriplet(
                    baked.LocalCharIndex, baked.LocalCharCount, QuantizeUnit(baked.LinePathCenterT)),
                lineWordUnits = PackByteTriplet(
                    baked.LocalWordIndex, baked.LocalWordCount, QuantizeUnit(baked.WordPathCenterT)),
            };
            var baseV1 = baseV0;
            baseV1.posY = yTopHalf;
            var baseV2 = baseV0;
            baseV2.posX = xRightHalf;
            var baseV3 = baseV2;
            baseV3.posY = yTopHalf;

            var vertexIndex = quadIndex * 4;
            var color = PackColor(
                (byte)Mathf.Min(baked.CharPosition, 255),
                (byte)Mathf.Min(layerIndex, 255),
                (byte)Mathf.Min(baked.CharCount, 255),
                (byte)copyIndex);
            var v0 = baseV0;
            var v1 = baseV1;
            var v2 = baseV2;
            var v3 = baseV3;
            v0.color = color;
            v1.color = color;
            v2.color = color;
            v3.color = color;
            vertices[vertexIndex] = v0;
            vertices[vertexIndex + 1] = v1;
            vertices[vertexIndex + 2] = v2;
            vertices[vertexIndex + 3] = v3;
            quadIndex++;
        }

        private static Mesh BuildMesh(BakedLayer[] layers, int totalQuads, int atlasWidth, int atlasHeight)
        {
            var totalVertices = totalQuads * 4;
            var totalIndices = totalQuads * 6;
            var indexFormat = totalVertices > 65535 ? IndexFormat.UInt32 : IndexFormat.UInt16;
            var meshDataArray = Mesh.AllocateWritableMeshData(1);
            var disposeMeshData = true;
            Mesh mesh = null;
            try
            {
                var meshData = meshDataArray[0];
                meshData.SetVertexBufferParams(totalVertices, VertexLayout);
                meshData.SetIndexBufferParams(totalIndices, indexFormat);

                var vertices = meshData.GetVertexData<PackedVertex>();
                var quadIndex = 0;
                for (var layerIndex = 0; layerIndex < layers.Length; layerIndex++)
                {
                    var layer = layers[layerIndex];
                    for (var copyIndex = layer.RepeaterCount - 1; copyIndex >= 0; copyIndex--)
                        foreach (var glyph in layer.Glyphs)
                            EmitGlyphCopy(vertices, ref quadIndex, glyph, layerIndex,
                                copyIndex, atlasWidth, atlasHeight);
                }

                if (indexFormat == IndexFormat.UInt32)
                    FillIndices(meshData.GetIndexData<uint>(), totalQuads);
                else
                    FillIndices(meshData.GetIndexData<ushort>(), totalQuads);

                meshData.subMeshCount = 1;
                meshData.SetSubMesh(0, new SubMeshDescriptor(0, totalIndices) { vertexCount = totalVertices },
                    MeshUpdateFlags.DontRecalculateBounds);

                mesh = new Mesh();
                disposeMeshData = false;
                Mesh.ApplyAndDisposeWritableMeshData(meshDataArray, mesh, MeshUpdateFlags.DontRecalculateBounds);
                mesh.bounds = new Bounds(Vector3.zero, Vector3.one * CullingBoundsSize);
                Debug.Log($"[Typography] Text mesh: {totalQuads} quads, {totalVertices} verts ({Marshal.SizeOf<PackedVertex>()} byte/vertex)");
                return mesh;
            }
            catch
            {
                if (mesh != null)
                    UnityEngine.Object.DestroyImmediate(mesh);
                throw;
            }
            finally
            {
                if (disposeMeshData)
                    meshDataArray.Dispose();
            }
        }

        private static void FillIndices(NativeArray<uint> indices, int totalQuads)
        {
            for (var quadIndex = 0; quadIndex < totalQuads; quadIndex++)
            {
                var vertexIndex = quadIndex * 4;
                var indexIndex = quadIndex * 6;
                indices[indexIndex] = (uint)vertexIndex;
                indices[indexIndex + 1] = (uint)(vertexIndex + 3);
                indices[indexIndex + 2] = (uint)(vertexIndex + 2);
                indices[indexIndex + 3] = (uint)vertexIndex;
                indices[indexIndex + 4] = (uint)(vertexIndex + 1);
                indices[indexIndex + 5] = (uint)(vertexIndex + 3);
            }
        }

        private static void FillIndices(NativeArray<ushort> indices, int totalQuads)
        {
            for (var quadIndex = 0; quadIndex < totalQuads; quadIndex++)
            {
                var vertexIndex = quadIndex * 4;
                var indexIndex = quadIndex * 6;
                indices[indexIndex] = (ushort)vertexIndex;
                indices[indexIndex + 1] = (ushort)(vertexIndex + 3);
                indices[indexIndex + 2] = (ushort)(vertexIndex + 2);
                indices[indexIndex + 3] = (ushort)vertexIndex;
                indices[indexIndex + 4] = (ushort)(vertexIndex + 1);
                indices[indexIndex + 5] = (ushort)(vertexIndex + 3);
            }
        }

        private static FontMetrics ResolveFontMetrics(AtlasMetadata atlas, int fontIndex)
        {
            if (atlas.PerFontMetrics != null
                && atlas.PerFontMetrics.TryGetValue(fontIndex, out var metrics)
                && (metrics.Ascender != 0f || metrics.Descender != 0f || metrics.LineHeight != 0f))
                return metrics;

            return new FontMetrics
            {
                LineHeight = DefaultLineHeightEm,
                Ascender = DefaultAscenderEm,
                Descender = DefaultDescenderEm,
            };
        }

        private static ResolvedElement ResolveElement(int codepoint, int fontIndex,
            Dictionary<(int codepoint, int fontIdx), GlyphMetrics> glyphs)
        {
            if (!glyphs.TryGetValue((codepoint, fontIndex), out var glyph))
                return new ResolvedElement { Advance = codepoint == ' ' ? 0.25f : 0.5f };

            return new ResolvedElement
            {
                Metrics = glyph,
                Advance = codepoint == ' ' ? glyph.Advance : glyph.Advance > 0f ? glyph.Advance : 0.5f,
                Drawable = codepoint != ' ' && glyph.HasAtlasBounds,
            };
        }
    }
}

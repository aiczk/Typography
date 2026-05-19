using System.Collections.Generic;
using System.Linq;
using System.Runtime.InteropServices;
using Unity.Collections;
using UnityEngine;
using UnityEngine.Rendering;
using Typography.Editor;

namespace Typography.Editor.Core
{
    public static class MeshBaker
    {
        private const float TextGlyphScale = 0.1f;
        private const float DefaultLineHeightEm = 1.2f;
        private const float DefaultAscenderEm = 0.8f;
        private const float DefaultDescenderEm = -0.2f;
        
        private const int RepeaterRange = 16;
        // Mirror Shader/Include/Constants.hlsl TEXT_LINE_IDX_RANGE / TEXT_WORD_IDX_RANGE.
        // Per-vertex line / word indices fit in [0, range-1]; the half-step encoding
        // (+0.5)/range stays well within fp16 precision for both axes.
        private const float LineIdxRange = 256f;
        private const float WordIdxRange = 256f;

        // Interleaved vertex layout — 56 byte/vertex (Tangent on Float32 to clear VRChat Security Check).
        [StructLayout(LayoutKind.Sequential)]
        private struct PackedVertex
        {
            // POSITION  : Float16 × 4 — zero-filled, shader derives corner from SV_VertexID.
            public ushort posX, posY, posZ, posW;
            // NORMAL    : Float16 × 4 — ((line_idx+0.5)/LineIdxRange, (word_idx+0.5)/WordIdxRange, baked_line_width_em, _).
            public ushort nrmX, nrmY, nrmZ, nrmW;
            // TANGENT   : Float32 × 4 — atlas UV rect (u, v, w, h), all 0..1.
            public float tanX, tanY, tanZ, tanW;
            // COLOR     : UNorm8 × 4 — (char_pos, text_id, char_count, _) byte-encoded.
            public uint color;
            // TEXCOORD0 : Float16 × 2 — (em_x, em_y) per vertex corner.
            public ushort uvX, uvY;
            // TEXCOORD2 : Float16 × 2 — (em_center_x, em_center_y).
            public ushort uv3X, uv3Y;
            // TEXCOORD3 : Float16 × 2 — ((repeater_idx+0.5)/REPEATER_RANGE, cumAdvance × TEXT_GLYPH_SCALE).
            public ushort uv4X, uv4Y;
            // TEXCOORD4 : Float16 × 4 — (word_center_x, line_center_x, line_center_y, _).
            public ushort uv5X, uv5Y, uv5Z, uv5W;
        }

        private static ushort F16(float v) => Mathf.FloatToHalf(v);
        private static uint PackColor(byte r, byte g, byte b, byte a) => r | ((uint)g << 8) | ((uint)b << 16) | ((uint)a << 24);

        public static (Mesh mesh, int[] lineCounts, int[] wordCounts, float[] maxLineWidthsEm, float[] textCentersYEm)
            BakeText(List<string> texts, List<int> fontIndices, List<int> repeaterCounts, AtlasMetadata atlas)
        {
            var layerCount = texts.Count;
            var lineCounts = new int[layerCount];
            var wordCounts = new int[layerCount];
            var maxLineWidthsEm = new float[layerCount];
            var textCentersYEm = new float[layerCount];

            var totalQuads = CountTextQuads(texts, fontIndices, repeaterCounts, atlas.Glyphs);
            var totalVerts = totalQuads * 4;
            var totalIdx = totalQuads * 6;

            var verts = new NativeArray<PackedVertex>(totalVerts, Allocator.Temp);
            var indices = new NativeArray<uint>(totalIdx, Allocator.Temp);

            var quadIdx = 0;
            for (var layerId = 0; layerId < layerCount; layerId++)
            {
                if (string.IsNullOrEmpty(texts[layerId])) continue;

                var fontIdx = layerId < fontIndices.Count ? fontIndices[layerId] : 0;
                var repeaterCount = layerId < repeaterCounts.Count ? Mathf.Clamp(repeaterCounts[layerId], 1, RepeaterRange) : 1;

                (lineCounts[layerId], wordCounts[layerId], maxLineWidthsEm[layerId], textCentersYEm[layerId]) = 
                    BakeOneLayer(verts, indices, ref quadIdx, layerId, texts[layerId], fontIdx, repeaterCount, atlas);
            }

            var mesh = BuildMesh(verts, indices, totalQuads);
            verts.Dispose();
            indices.Dispose();
            return (mesh, lineCounts, wordCounts, maxLineWidthsEm, textCentersYEm);
        }

        private static Mesh BuildMesh(NativeArray<PackedVertex> verts, NativeArray<uint> indices, int totalQuads)
        {
            var totalVerts = totalQuads * 4;
            var totalIdx = totalQuads * 6;
            var mesh = new Mesh
            {
                indexFormat = totalVerts > 65535 ? IndexFormat.UInt32 : IndexFormat.UInt16,
            };

            mesh.SetVertexBufferParams(totalVerts,
                new VertexAttributeDescriptor(VertexAttribute.Position,  VertexAttributeFormat.Float16, 4),
                new VertexAttributeDescriptor(VertexAttribute.Normal,    VertexAttributeFormat.Float16, 4),
                new VertexAttributeDescriptor(VertexAttribute.Tangent,   VertexAttributeFormat.Float32, 4),
                new VertexAttributeDescriptor(VertexAttribute.Color,     VertexAttributeFormat.UNorm8,  4),
                new VertexAttributeDescriptor(VertexAttribute.TexCoord0, VertexAttributeFormat.Float16, 2),
                new VertexAttributeDescriptor(VertexAttribute.TexCoord2, VertexAttributeFormat.Float16, 2),
                new VertexAttributeDescriptor(VertexAttribute.TexCoord3, VertexAttributeFormat.Float16, 2),
                new VertexAttributeDescriptor(VertexAttribute.TexCoord4, VertexAttributeFormat.Float16, 4));
            mesh.SetVertexBufferData(verts, 0, 0, totalVerts);

            if (mesh.indexFormat == IndexFormat.UInt32)
            {
                mesh.SetIndexBufferParams(totalIdx, IndexFormat.UInt32);
                mesh.SetIndexBufferData(indices, 0, 0, totalIdx);
            }
            else
            {
                var indices16 = new NativeArray<ushort>(totalIdx, Allocator.Temp);
                for (var i = 0; i < totalIdx; i++) indices16[i] = (ushort)indices[i];
                mesh.SetIndexBufferParams(totalIdx, IndexFormat.UInt16);
                mesh.SetIndexBufferData(indices16, 0, 0, totalIdx);
                indices16.Dispose();
            }

            mesh.subMeshCount = 1;
            mesh.SetSubMesh(0, new SubMeshDescriptor(0, totalIdx)
            {
                vertexCount = totalVerts,
            }, MeshUpdateFlags.DontRecalculateBounds);
            mesh.bounds = new Bounds(Vector3.zero, Vector3.one * 100);
            Debug.Log($"[Typography] Text mesh: {totalQuads} quads, {totalVerts} verts (56 byte/vertex)");
            return mesh;
        }

        private static (int lineCount, int wordCount, float maxLineWidthEm, float textCenterYEm) BakeOneLayer(
            NativeArray<PackedVertex> verts, NativeArray<uint> indices, ref int quadIdx,
            int layerId, string text, int fontIdx, int repeaterCount, AtlasMetadata atlas)
        {
            var totalCharCount = Tokenizer.CountElementsInText(text);

            var fontMetrics = ResolveFontMetrics(atlas, fontIdx);
            var lineHeightEm = fontMetrics.LineHeight > 0f ? fontMetrics.LineHeight : DefaultLineHeightEm;
            var textCenterYEm = (fontMetrics.Ascender + fontMetrics.Descender) * 0.5f;

            var emY = 0f;
            var globalCharPos = 0;
            var layerWordIdx = 0;
            var layerLineIdx = 0;
            var layerMaxLineWidthEm = 0f;

            foreach (var line in text.Replace("\r", "").Split('\n'))
            {
                var wordsInLine = BakeOneLine(verts, indices, ref quadIdx,
                    line, layerId, fontIdx, repeaterCount,
                    emY, layerLineIdx, layerWordIdx, totalCharCount,
                    ref globalCharPos,
                    ref layerMaxLineWidthEm,
                    fontMetrics,
                    atlas);
                layerWordIdx += wordsInLine;
                layerLineIdx++;
                emY -= lineHeightEm;
            }

            return (Mathf.Min(layerLineIdx, 255),
                    Mathf.Min(layerWordIdx, 255),
                    layerMaxLineWidthEm,
                    textCenterYEm);
        }

        private static FontMetrics ResolveFontMetrics(AtlasMetadata atlas, int fontIdx)
        {
            if (atlas.PerFontMetrics != null
                && atlas.PerFontMetrics.TryGetValue(fontIdx, out var m)
                && (m.Ascender != 0f || m.Descender != 0f || m.LineHeight != 0f))
            {
                return m;
            }
            return new FontMetrics
            {
                LineHeight = DefaultLineHeightEm,
                Ascender = DefaultAscenderEm,
                Descender = DefaultDescenderEm,
            };
        }

        private static int BakeOneLine(
            NativeArray<PackedVertex> verts, NativeArray<uint> indices, ref int quadIdx,
            string line, int layerId, int fontIdx, int repeaterCount,
            float emY, int layerLineIdx, int layerWordIdx, int totalCharCount,
            ref int globalCharPos,
            ref float layerMaxLineWidthEm,
            FontMetrics fontMetrics,
            AtlasMetadata atlas)
        {
            var bakedLineWidth = ComputeLineMetricsBaked(line, fontIdx, atlas.Glyphs);
            if (bakedLineWidth > layerMaxLineWidthEm)
                layerMaxLineWidthEm = bakedLineWidth;

            var elementInfos = Tokenizer.ExtractElementsWithMetadata(line);

            var cumAdvance = 0f;
            var maxLocalWordIdx = -1;

            var lineCenterYEm = emY + (fontMetrics.Ascender + fontMetrics.Descender) * 0.5f;

            var currentWordIdx = -1;
            var word = new GroupBounds(); 
            word.ResetAt(quadIdx);
            var lineBounds = new GroupBounds(); 
            lineBounds.ResetAt(quadIdx);

            foreach (var info in elementInfos)
            {
                var element = info.Element;
                if (info.WordIdx > maxLocalWordIdx) maxLocalWordIdx = info.WordIdx;
                var globalWordIdx = layerWordIdx + info.WordIdx;

                if (info.WordIdx != currentWordIdx)
                {
                    FlushWordCenter(verts, word, quadIdx, lineCenterYEm);
                    currentWordIdx = info.WordIdx;
                    word.ResetAt(quadIdx);
                }

                if (element != " "
                    && atlas.Glyphs.TryGetValue((element, fontIdx), out var glyph)
                    && glyph.HasAtlasBounds)
                {
                    EmitGlyphCopies(verts, indices, ref quadIdx,
                        glyph, atlas.Width, atlas.Height,
                        cumAdvance, emY,
                        layerId, layerLineIdx, globalWordIdx, globalCharPos,
                        totalCharCount, bakedLineWidth,
                        repeaterCount,
                        ref word, ref lineBounds);
                }
                else if (element != " ")
                {
                    Debug.LogWarning($"[Typography] Missing glyph '{element}' (U+{char.ConvertToUtf32(element, 0):X4}) in fontIdx={fontIdx}.");
                }

                cumAdvance += ResolveAdvance(element, fontIdx, atlas.Glyphs);
                globalCharPos++;
            }

            FlushWordCenter(verts, word, quadIdx, lineCenterYEm);
            FlushLineCenter(verts, lineBounds, quadIdx, lineCenterYEm);

            return maxLocalWordIdx >= 0 ? maxLocalWordIdx + 1 : 0;
        }

        private static void EmitGlyphCopies(
            NativeArray<PackedVertex> verts, NativeArray<uint> indices, ref int quadIdx,
            GlyphMetrics glyph, int atlasW, int atlasH,
            float cumAdvance, float emY,
            int layerId, int layerLineIdx, int globalWordIdx, int globalCharPos,
            int totalCharCount, float bakedLineWidth,
            int repeaterCount,
            ref GroupBounds wordBounds, ref GroupBounds lineBounds)
        {
            float invW = 1f / atlasW, invH = 1f / atlasH;
            var atlasU = glyph.AtlasLeft * invW;
            var atlasV = glyph.AtlasBottom * invH;
            var atlasRectW = (glyph.AtlasRight - glyph.AtlasLeft) * invW;
            var atlasRectH = (glyph.AtlasTop - glyph.AtlasBottom) * invH;

            var xL = (cumAdvance + glyph.PlaneLeft) * TextGlyphScale;
            var xR = (cumAdvance + glyph.PlaneRight) * TextGlyphScale;
            var yB = (emY + glyph.PlaneBottom) * TextGlyphScale;
            var yT = (emY + glyph.PlaneTop) * TextGlyphScale;
            var cumX = cumAdvance * TextGlyphScale;

            wordBounds.Track(xL, xR);
            lineBounds.Track(xL, xR);

            var emCx = (xL + xR) * 0.5f;
            var emCy = (yB + yT) * 0.5f;

            var nrmX = F16((layerLineIdx + 0.5f) / LineIdxRange);
            var nrmY = F16((globalWordIdx + 0.5f) / WordIdxRange);
            var nrmZ = F16(bakedLineWidth);

            ushort uv3Xh = F16(emCx), uv3Yh = F16(emCy);

            var charPosByte = (byte)Mathf.Min(globalCharPos, 255);
            var textIdByte = (byte)Mathf.Min(layerId, 255);
            var charCountByte = (byte)Mathf.Min(totalCharCount, 255);
            var colPacked = PackColor(charPosByte, textIdByte, charCountByte, 0);

            ushort xLh = F16(xL), xRh = F16(xR), yBh = F16(yB), yTh = F16(yT);
            var cumXh = F16(cumX);

            for (var copyIdx = 0; copyIdx < repeaterCount; copyIdx++)
            {
                var v = quadIdx * 4;
                var t = quadIdx * 6;
                var uv4Xh = F16((copyIdx + 0.5f) / RepeaterRange);

                var v0 = new PackedVertex {
                    nrmX = nrmX, nrmY = nrmY, nrmZ = nrmZ,
                    tanX = atlasU, tanY = atlasV, tanZ = atlasRectW, tanW = atlasRectH,
                    color = colPacked,
                    uvX = xLh, uvY = yBh,
                    uv3X = uv3Xh, uv3Y = uv3Yh,
                    uv4X = uv4Xh, uv4Y = cumXh,
                };
                var v1 = v0; v1.uvX = xLh; v1.uvY = yTh;
                var v2 = v0; v2.uvX = xRh; v2.uvY = yBh;
                var v3 = v0; v3.uvX = xRh; v3.uvY = yTh;

                verts[v + 0] = v0;
                verts[v + 1] = v1;
                verts[v + 2] = v2;
                verts[v + 3] = v3;

                indices[t + 0] = (uint)(v + 0);
                indices[t + 1] = (uint)(v + 3);
                indices[t + 2] = (uint)(v + 2);
                indices[t + 3] = (uint)(v + 0);
                indices[t + 4] = (uint)(v + 1);
                indices[t + 5] = (uint)(v + 3);
                quadIdx++;
            }
        }

        private struct GroupBounds
        {
            public float MinX, MaxX;
            public int StartQuad;

            public void ResetAt(int quadIdx)
            {
                MinX = float.MaxValue;
                MaxX = float.MinValue;
                StartQuad = quadIdx;
            }

            public void Track(float xL, float xR)
            {
                if (xL < MinX) MinX = xL;
                if (xR > MaxX) MaxX = xR;
            }
        }

        private static void FlushWordCenter(NativeArray<PackedVertex> verts, GroupBounds bounds, int endQuad, float lineCenterYEm)
        {
            if (bounds.StartQuad >= endQuad || bounds.MinX > bounds.MaxX) return;
            var wcx = (bounds.MinX + bounds.MaxX) * 0.5f;
            var wcxH = F16(wcx);
            var lcyH = F16(lineCenterYEm);
            for (var q = bounds.StartQuad; q < endQuad; q++)
            {
                var vBase = q * 4;
                for (var c = 0; c < 4; c++)
                {
                    var pv = verts[vBase + c];
                    pv.uv5X = wcxH;
                    pv.uv5Z = lcyH;
                    verts[vBase + c] = pv;
                }
            }
        }

        private static void FlushLineCenter(NativeArray<PackedVertex> verts, GroupBounds bounds, int endQuad, float lineCenterYEm)
        {
            if (bounds.StartQuad >= endQuad || bounds.MinX > bounds.MaxX) return;
            var lcx = (bounds.MinX + bounds.MaxX) * 0.5f;
            var lcxH = F16(lcx);
            var lcyH = F16(lineCenterYEm);
            for (var q = bounds.StartQuad; q < endQuad; q++)
            {
                var vBase = q * 4;
                for (var c = 0; c < 4; c++)
                {
                    var pv = verts[vBase + c];
                    pv.uv5Y = lcxH;
                    pv.uv5Z = lcyH;
                    verts[vBase + c] = pv;
                }
            }
        }

        private static int CountTextQuads(List<string> texts, List<int> fontIndices, List<int> repeaterCounts, Dictionary<(string ch, int fontIdx), GlyphMetrics> glyphMap)
        {
            var total = 0;
            for (var i = 0; i < texts.Count; i++)
            {
                if (string.IsNullOrEmpty(texts[i])) continue;
                var fontIdx = i < fontIndices.Count ? fontIndices[i] : 0;
                var repeaterCount = i < repeaterCounts.Count ? Mathf.Clamp(repeaterCounts[i], 1, RepeaterRange) : 1;
                var layerQuads = 0;
                foreach (var element in Tokenizer.ExtractElements(texts[i]).Where(element => element != "\n" && element != " "))
                {
                    if (glyphMap.TryGetValue((element, fontIdx), out var gm) && gm.HasAtlasBounds)
                        layerQuads++;
                }
                total += layerQuads * repeaterCount;
            }
            return total;
        }

        private static float ComputeLineMetricsBaked(string line, int fontIdx, Dictionary<(string ch, int fontIdx), GlyphMetrics> glyphMap)
        {
            var w = 0f;
            foreach (var element in Tokenizer.ExtractElements(line))
                w += ResolveAdvance(element, fontIdx, glyphMap);
            return w;
        }

        private static float ResolveAdvance(string element, int fontIdx, Dictionary<(string ch, int fontIdx), GlyphMetrics> glyphMap)
        {
            if (element == " ")
                return glyphMap.TryGetValue((element, fontIdx), out var sp) ? sp.Advance : 0.25f;
            if (glyphMap.TryGetValue((element, fontIdx), out var gm) && gm.Advance > 0f)
                return gm.Advance;
            return 0.5f;
        }
    }
}

using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Core
{
    public static class MaterialFonts
    {
        private const string FontsTag = "_Typography_Fonts";
        private const string LayerGuidPrefix = "_Typography_FontGuid_";

        public static List<Font> GetFonts(Material mat)
        {
            var fonts = new List<Font>();
            if (mat == null) return fonts;
            var raw = mat.GetTag(FontsTag, false, "");
            if (string.IsNullOrEmpty(raw)) return fonts;

            var sep = raw.IndexOf(':');
            if (sep < 0 || !int.TryParse(raw[..sep], out var count) || count <= 0) return fonts;

            var parts = raw[(sep + 1)..].Split(',');
            for (var i = 0; i < count; i++)
            {
                var guid = i < parts.Length ? parts[i] : "";
                if (string.IsNullOrEmpty(guid)) { fonts.Add(null); continue; }
                var path = AssetDatabase.GUIDToAssetPath(guid);
                fonts.Add(string.IsNullOrEmpty(path) ? null : AssetDatabase.LoadAssetAtPath<Font>(path));
            }
            return fonts;
        }

        public static string GetFontsTagRaw(Material mat)
            => mat == null ? "" : mat.GetTag(FontsTag, false, "");

        public static void SetFonts(Material mat, List<Font> fonts)
        {
            if (mat == null) return;
            Undo.RecordObject(mat, "Change Typography Fonts");
            var guids = fonts.Select(f =>
                f != null ? AssetDatabase.AssetPathToGUID(AssetDatabase.GetAssetPath(f)) : "");
            mat.SetOverrideTag(FontsTag, $"{fonts.Count}:{string.Join(",", guids)}");
            EditorUtility.SetDirty(mat);
        }

        public static string GetLayerFontGuid(Material mat, string layerId)
        {
            return mat == null ? "" : mat.GetTag(LayerGuidPrefix + layerId, false, "");
        }

        // GUID is the source of truth for which font a layer uses; _FontIndex{N} is derived
        // and rewritten whenever the fonts list mutates so shader uniforms stay in sync.
        public static void SetLayerFont(Material mat, string layerId, Font font, List<Font> fonts)
        {
            if (mat == null) return;
            Undo.RecordObject(mat, "Change Layer Font");
            var guid = font != null ? AssetDatabase.AssetPathToGUID(AssetDatabase.GetAssetPath(font)) : "";
            mat.SetOverrideTag(LayerGuidPrefix + layerId, guid);
            var propName = $"_FontIndex{layerId}";
            if (mat.HasProperty(propName))
                mat.SetInt(propName, Mathf.Max(0, IndexOfFontGuid(fonts, guid)));
            EditorUtility.SetDirty(mat);
        }

        public static int IndexOfFontGuid(List<Font> fonts, string guid)
        {
            if (string.IsNullOrEmpty(guid)) return -1;
            for (var i = 0; i < fonts.Count; i++)
            {
                if (fonts[i] == null) continue;
                var path = AssetDatabase.GetAssetPath(fonts[i]);
                if (!string.IsNullOrEmpty(path) && AssetDatabase.AssetPathToGUID(path) == guid)
                    return i;
            }
            return -1;
        }

        // For layers without a GUID tag, derive one from the legacy _FontIndex{N} value against the current
        // fonts list. Lets pre-GUID materials transition transparently on first open without an explicit
        // migration step. Idempotent — already-tagged layers are skipped.
        public static void BackfillAllLayerGuids(Material mat, List<Font> fonts)
        {
            if (mat == null) return;
            var dirty = false;
            for (var i = 0; i < Pipeline.LayerCount; i++)
            {
                var layerId = i.ToString();
                var existing = mat.GetTag(LayerGuidPrefix + layerId, false, "");
                if (!string.IsNullOrEmpty(existing)) continue;

                var propName = $"_FontIndex{layerId}";
                if (!mat.HasProperty(propName)) continue;
                var legacyIndex = mat.GetInt(propName);
                if (legacyIndex < 0 || legacyIndex >= fonts.Count || fonts[legacyIndex] == null) continue;

                var path = AssetDatabase.GetAssetPath(fonts[legacyIndex]);
                if (string.IsNullOrEmpty(path)) continue;
                var guid = AssetDatabase.AssetPathToGUID(path);
                if (string.IsNullOrEmpty(guid)) continue;

                mat.SetOverrideTag(LayerGuidPrefix + layerId, guid);
                dirty = true;
            }
            if (dirty) EditorUtility.SetDirty(mat);
        }

        // Recompute every layer's _FontIndex{N} from its stored GUID against the current fonts list.
        // Call after any mutation to the fonts list (add / remove / slot reassignment).
        public static void ResolveAllLayerIndices(Material mat)
        {
            if (mat == null) return;
            var fonts = GetFonts(mat);
            Undo.RecordObject(mat, "Resolve Font Indices");
            for (var i = 0; i < Pipeline.LayerCount; i++)
            {
                var propName = $"_FontIndex{i}";
                if (!mat.HasProperty(propName)) continue;
                var guid = mat.GetTag(LayerGuidPrefix + i, false, "");
                mat.SetInt(propName, Mathf.Max(0, IndexOfFontGuid(fonts, guid)));
            }
            EditorUtility.SetDirty(mat);
        }
    }
}

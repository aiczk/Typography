using System.Collections.Generic;
using System.Linq;
using System.Runtime.CompilerServices;
using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Core
{
    public readonly struct FontEntry
    {
        public readonly string Guid;
        public readonly Font Font;

        public FontEntry(string guid, Font font)
        {
            Guid = guid;
            Font = font;
        }
    }

    public sealed class FontCatalog
    {
        private readonly Dictionary<string, int> _indices;

        public readonly string RawTag;
        public readonly FontEntry[] Entries;
        public readonly string[] PopupOptions;
        public readonly int[] PopupValues;
        public readonly string[] PopupOptionsWithMissing;
        public readonly int[] PopupValuesWithMissing;

        public int Count => Entries.Length;
        public bool HasAnyFont { get; }

        public FontCatalog(string rawTag, FontEntry[] entries)
        {
            RawTag = rawTag;
            Entries = entries;
            _indices = new Dictionary<string, int>();
            PopupOptions = new string[entries.Length + 1];
            PopupValues = new int[entries.Length + 1];
            PopupOptions[0] = "(None)";
            PopupValues[0] = -1;
            for (var i = 0; i < entries.Length; i++)
            {
                if (entries[i].Font != null
                    && !string.IsNullOrEmpty(entries[i].Guid)
                    && !_indices.ContainsKey(entries[i].Guid))
                    _indices.Add(entries[i].Guid, i);
                if (entries[i].Font != null)
                    HasAnyFont = true;

                PopupOptions[i + 1] = entries[i].Font != null ? entries[i].Font.name : "(missing)";
                PopupValues[i + 1] = i;
            }

            PopupOptionsWithMissing = new string[PopupOptions.Length + 1];
            PopupValuesWithMissing = new int[PopupValues.Length + 1];
            PopupOptions.CopyTo(PopupOptionsWithMissing, 0);
            PopupValues.CopyTo(PopupValuesWithMissing, 0);
            PopupOptionsWithMissing[^1] = "(missing)";
            PopupValuesWithMissing[^1] = -2;
        }

        public int IndexOfGuid(string guid)
            => !string.IsNullOrEmpty(guid) && _indices.TryGetValue(guid, out var index) ? index : -1;

        public Font[] CopyFonts()
        {
            var fonts = new Font[Entries.Length];
            for (var i = 0; i < Entries.Length; i++)
                fonts[i] = Entries[i].Font;
            return fonts;
        }
    }

    public static class MaterialFonts
    {
        private const string FontsTag = "_Typography_Fonts";
        private const string LayerGuidPrefix = "_Typography_FontGuid_";
        private static readonly FontCatalog EmptyCatalog = new("", new FontEntry[0]);
        private static readonly string[] LayerGuidTags = BuildLayerGuidTags();

        private sealed class CachedCatalog
        {
            public FontCatalog Catalog;
        }

        private static ConditionalWeakTable<Material, CachedCatalog> CatalogCache = new();

        static MaterialFonts()
        {
            EditorApplication.projectChanged += ClearCatalogCache;
        }

        private static void ClearCatalogCache()
            => CatalogCache = new ConditionalWeakTable<Material, CachedCatalog>();

        public static FontCatalog GetCatalog(Material mat)
        {
            if (mat == null)
                return EmptyCatalog;

            var raw = GetFontsTagRaw(mat);
            if (CatalogCache.TryGetValue(mat, out var cached)
                && cached.Catalog.RawTag == raw)
                return cached.Catalog;

            var catalog = ParseCatalog(raw);
            CatalogCache.Remove(mat);
            CatalogCache.Add(mat, new CachedCatalog { Catalog = catalog });
            return catalog;
        }

        public static string GetFontsTagRaw(Material mat)
            => mat == null ? "" : mat.GetTag(FontsTag, false, "");

        public static void SetFonts(Material mat, IList<Font> fonts)
        {
            if (mat == null) return;
            Undo.RecordObject(mat, "Change Typography Fonts");
            var guids = fonts.Select(font =>
                font != null ? AssetDatabase.AssetPathToGUID(AssetDatabase.GetAssetPath(font)) : "");
            mat.SetOverrideTag(FontsTag, $"{fonts.Count}:{string.Join(",", guids)}");
            CatalogCache.Remove(mat);
            EditorUtility.SetDirty(mat);
        }

        public static string GetLayerFontGuid(Material mat, int layerId)
            => mat == null ? "" : mat.GetTag(GetLayerGuidTag(layerId), false, "");

        public static void SetLayerFont(Material mat, int layerId, Font font)
            => SetLayerFont(mat, GetLayerGuidTag(layerId), font);

        private static void SetLayerFont(Material mat, string tagName, Font font)
        {
            if (mat == null) return;
            Undo.RecordObject(mat, "Change Layer Font");
            var guid = font != null ? AssetDatabase.AssetPathToGUID(AssetDatabase.GetAssetPath(font)) : "";
            mat.SetOverrideTag(tagName, guid);
            EditorUtility.SetDirty(mat);
        }

        private static string[] BuildLayerGuidTags()
        {
            var tags = new string[Pipeline.LayerCount];
            for (var i = 0; i < tags.Length; i++)
                tags[i] = LayerGuidPrefix + i;
            return tags;
        }

        private static string GetLayerGuidTag(int layerId)
            => layerId >= 0 && layerId < LayerGuidTags.Length
                ? LayerGuidTags[layerId]
                : LayerGuidPrefix + layerId;

        private static FontCatalog ParseCatalog(string raw)
        {
            if (string.IsNullOrEmpty(raw))
                return new FontCatalog(raw, new FontEntry[0]);

            var separator = raw.IndexOf(':');
            if (separator < 0 || !int.TryParse(raw[..separator], out var count) || count <= 0)
                return new FontCatalog(raw, new FontEntry[0]);

            var parts = raw[(separator + 1)..].Split(',');
            var entries = new FontEntry[count];
            for (var i = 0; i < count; i++)
            {
                var guid = i < parts.Length ? parts[i] : "";
                Font font = null;
                if (!string.IsNullOrEmpty(guid))
                {
                    var path = AssetDatabase.GUIDToAssetPath(guid);
                    if (!string.IsNullOrEmpty(path))
                        font = AssetDatabase.LoadAssetAtPath<Font>(path);
                }
                entries[i] = new FontEntry(guid, font);
            }
            return new FontCatalog(raw, entries);
        }
    }
}

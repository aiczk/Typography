using System.Collections.Generic;
using System.Linq;
using Typography.Editor.Core;
using UnityEditor;
using UnityEditorInternal;
using UnityEngine;

namespace Typography.Editor.Drawers
{
    public class FontsDrawer : MaterialPropertyDrawer
    {
        private const float ElementHeight = 20f;
        private const float HeaderHeight = 18f;
        private const float FooterHeight = 20f;
        private const float Padding = 2f;

        private static readonly Dictionary<string, ReorderableListState> StateCache = new();

        private class ReorderableListState
        {
            public List<Font> Fonts;
            public ReorderableList List;
        }

        public FontsDrawer() { }
        public FontsDrawer(string unused) { }

        public override float GetPropertyHeight(MaterialProperty prop, string label, MaterialEditor editor)
        {
            var state = GetOrCreateState(editor);
            return state?.List?.GetHeight() ?? ElementHeight;
        }

        public override void OnGUI(Rect position, MaterialProperty prop, GUIContent label, MaterialEditor editor)
        {
            var state = GetOrCreateState(editor);
            if (state?.List == null) return;

            var mat = editor?.target as Material;
            var busy = Pipeline.IsGenerating(mat);

            var listRect = EditorGUI.IndentedRect(position);
            var oldIndent = EditorGUI.indentLevel;

            EditorGUI.indentLevel = 0;
            using (new EditorGUI.DisabledScope(busy))
                state.List.DoList(listRect);
            EditorGUI.indentLevel = oldIndent;
        }

        private ReorderableListState GetOrCreateState(MaterialEditor editor)
        {
            if (editor?.target is not Material mat)
                return null;

            var key = AssetPaths.GetMaterialKey(mat);

            if (!StateCache.TryGetValue(key, out var state))
            {
                state = CreateState(mat);
                StateCache[key] = state;
                return state;
            }

            SyncFontsFromStorage(state, mat);
            return state;
        }

        private static void SyncFontsFromStorage(ReorderableListState state, Material mat)
        {
            var storageFonts = MaterialFonts.GetFonts(mat);
            if (FontsEqual(state.Fonts, storageFonts))
                return;

            state.Fonts.Clear();
            state.Fonts.AddRange(storageFonts);
        }

        private static bool FontsEqual(List<Font> a, List<Font> b)
        {
            return a.Count == b.Count && !a.Where((t, i) => t != b[i]).Any();
        }

        private ReorderableListState CreateState(Material mat)
        {
            var fonts = MaterialFonts.GetFonts(mat);
            MaterialFonts.BackfillAllLayerGuids(mat, fonts);
            var state = new ReorderableListState
            {
                Fonts = fonts
            };

            state.List = new ReorderableList(
                state.Fonts,
                typeof(Font),
                false,
                true,
                true,
                true
            )
            {
                elementHeight = ElementHeight,
                headerHeight = HeaderHeight,
                footerHeight = FooterHeight,

                drawHeaderCallback = rect =>
                {
                    EditorGUI.LabelField(rect, $"Fonts ({state.Fonts.Count})");
                },

                drawElementCallback = (rect, index, _, _) =>
                {
                    rect.y += Padding;
                    rect.height = ElementHeight - Padding * 2;

                    var indexRect = new Rect(rect.x, rect.y, 20f, rect.height);
                    EditorGUI.LabelField(indexRect, $"{index}:");

                    var fontRect = new Rect(rect.x + 14f, rect.y, rect.width - 15f, rect.height);
                    EditorGUI.BeginChangeCheck();
                    var newFont = (Font)EditorGUI.ObjectField(fontRect, state.Fonts[index], typeof(Font), false);
                    if (EditorGUI.EndChangeCheck())
                    {
                        state.Fonts[index] = newFont;
                        MaterialFonts.SetFonts(mat, state.Fonts);
                        MaterialFonts.ResolveAllLayerIndices(mat);
                    }
                },

                onAddCallback = _ =>
                {
                    state.Fonts.Add(null);
                    MaterialFonts.SetFonts(mat, state.Fonts);
                    MaterialFonts.ResolveAllLayerIndices(mat);
                },

                onRemoveCallback = list =>
                {
                    if (list.index < 0 || list.index >= state.Fonts.Count)
                        return;

                    state.Fonts.RemoveAt(list.index);
                    MaterialFonts.SetFonts(mat, state.Fonts);
                    MaterialFonts.ResolveAllLayerIndices(mat);
                },

                onCanRemoveCallback = _ => state.Fonts.Count > 0
            };

            return state;
        }

        public static List<Font> GetAllFonts(Material mat)
        {
            var fonts = MaterialFonts.GetFonts(mat);
            while (fonts.Count > 0 && fonts[^1] == null)
                fonts.RemoveAt(fonts.Count - 1);
            return fonts;
        }
    }
}

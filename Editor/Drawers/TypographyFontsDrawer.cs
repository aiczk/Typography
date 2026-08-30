using System.Collections.Generic;
using System.Runtime.CompilerServices;
using Typography.Editor.Core;
using UnityEditor;
using UnityEditorInternal;
using UnityEngine;

namespace Typography.Editor.Drawers
{
    public class TypographyFontsDrawer : MaterialPropertyDrawer
    {
        private const float ElementHeight = 20f;
        private const float HeaderHeight = 18f;
        private const float FooterHeight = 20f;
        private const float Padding = 2f;

        private static readonly ConditionalWeakTable<Material, ReorderableListState> StateCache = new();

        private class ReorderableListState
        {
            public List<Font> Fonts;
            public ReorderableList List;
            public string RawTag;
            public GUIContent Header;
        }

        public TypographyFontsDrawer() { }
        public TypographyFontsDrawer(string unused) { }

        public override float GetPropertyHeight(MaterialProperty prop, string label, MaterialEditor editor)
        {
            Thry.ThryEditor.ShaderProperty.RegisterDrawer(this);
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

            if (!StateCache.TryGetValue(mat, out var state))
            {
                state = CreateState(mat);
                StateCache.Add(mat, state);
                return state;
            }

            SyncFontsFromStorage(state, mat);
            return state;
        }

        private static void SyncFontsFromStorage(ReorderableListState state, Material mat)
        {
            var raw = MaterialFonts.GetFontsTagRaw(mat);
            if (raw == state.RawTag)
                return;

            var catalog = MaterialFonts.GetCatalog(mat);
            state.RawTag = catalog.RawTag;
            state.Fonts.Clear();
            foreach (var entry in catalog.Entries)
                state.Fonts.Add(entry.Font);
            UpdateHeader(state);
        }

        private ReorderableListState CreateState(Material mat)
        {
            var catalog = MaterialFonts.GetCatalog(mat);
            var fonts = new List<Font>(catalog.Count);
            foreach (var entry in catalog.Entries)
                fonts.Add(entry.Font);
            var state = new ReorderableListState
            {
                Fonts = fonts,
                RawTag = catalog.RawTag,
                Header = new GUIContent(),
            };
            UpdateHeader(state);

            state.List = new ReorderableList(
                state.Fonts,
                typeof(Font),
                true,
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
                    EditorGUI.LabelField(rect, state.Header);
                },

                drawElementCallback = (rect, index, _, _) =>
                {
                    rect.y += Padding;
                    rect.height = ElementHeight - Padding * 2;

                    EditorGUI.BeginChangeCheck();
                    var newFont = (Font)EditorGUI.ObjectField(rect, state.Fonts[index], typeof(Font), false);
                    if (EditorGUI.EndChangeCheck())
                    {
                        state.Fonts[index] = newFont;
                        MaterialFonts.SetFonts(mat, state.Fonts);
                        state.RawTag = MaterialFonts.GetFontsTagRaw(mat);
                    }
                },

                onAddCallback = _ =>
                {
                    state.Fonts.Add(null);
                    MaterialFonts.SetFonts(mat, state.Fonts);
                    state.RawTag = MaterialFonts.GetFontsTagRaw(mat);
                    UpdateHeader(state);
                },

                onRemoveCallback = list =>
                {
                    if (list.index < 0 || list.index >= state.Fonts.Count)
                        return;

                    state.Fonts.RemoveAt(list.index);
                    MaterialFonts.SetFonts(mat, state.Fonts);
                    state.RawTag = MaterialFonts.GetFontsTagRaw(mat);
                    UpdateHeader(state);
                },

                onReorderCallback = _ =>
                {
                    MaterialFonts.SetFonts(mat, state.Fonts);
                    state.RawTag = MaterialFonts.GetFontsTagRaw(mat);
                },

                onCanRemoveCallback = _ => state.Fonts.Count > 0
            };

            return state;
        }

        private static void UpdateHeader(ReorderableListState state)
            => state.Header.text = $"Fonts ({state.Fonts.Count})";
    }
}

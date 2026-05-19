using System.Collections.Generic;
using Typography.Editor.Core;
using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Drawers
{
    public class TextDrawer : MaterialPropertyDrawer
    {
        private const string TagPrefix = "_Typography_Text_";
        private const int MinTextLines = 1;
        private const int MaxTextLines = 5;

        private static float RowHeight => EditorGUIUtility.singleLineHeight;
        private const float ButtonWidth = 50f;

        public TextDrawer() { }
        public TextDrawer(string unused) { }

        public override void OnGUI(Rect position, MaterialProperty prop, GUIContent label, MaterialEditor editor)
        {
            var mat = (Material)prop.targets[0];
            var id = GetIdFromPropertyName(prop.name);
            DrawTextMode(position, mat, id, label);
        }

        public override float GetPropertyHeight(MaterialProperty prop, string label, MaterialEditor editor)
        {
            if (prop.targets.Length == 0 || prop.targets[0] is not Material mat)
                return RowHeight * 2 + 2f;
            var id = GetIdFromPropertyName(prop.name);
            var text = GetText(mat, id);
            return RowHeight * GetVisibleLineCount(text) + RowHeight + 4f;
        }

        private void DrawTextMode(Rect position, Material mat, string id, GUIContent label)
        {
            var text = GetText(mat, id);
            var fonts = FontsDrawer.GetAllFonts(mat);
            var busy = Pipeline.IsGenerating(mat);

            var textAreaHeight = RowHeight * GetVisibleLineCount(text);
            var firstLineRect = new Rect(position.x, position.y, position.width - ButtonWidth - 4f, RowHeight);
            var fieldRect = EditorGUI.PrefixLabel(firstLineRect, label);
            // PrefixLabel includes the indent in its returned x; pull it back so the TextArea aligns with sibling fields.
            var indentOffset = EditorGUI.indentLevel * 15f;
            var textAreaRect = new Rect(fieldRect.x - indentOffset, fieldRect.y, fieldRect.width + indentOffset, textAreaHeight);
            var buttonRect = new Rect(position.xMax - ButtonWidth, position.y, ButtonWidth, RowHeight);

            using (new EditorGUI.DisabledScope(busy))
            {
                EditorGUI.BeginChangeCheck();
                var newText = EditorGUI.TextArea(textAreaRect, text);
                if (EditorGUI.EndChangeCheck())
                    SaveText(mat, id, newText);
            }

            using (new EditorGUI.DisabledScope(fonts.Count == 0 || busy))
            {
                if (GUI.Button(buttonRect, "Gen"))
                    Pipeline.Generate(mat, fonts);
            }

            var fontRect = new Rect(position.x, position.y + textAreaHeight + 2f, position.width, RowHeight);
            using (new EditorGUI.DisabledScope(busy))
                DrawFontPopup(fontRect, mat, id, fonts);
        }

        private static int GetVisibleLineCount(string text)
        {
            if (string.IsNullOrEmpty(text)) return MinTextLines;
            var lines = 1;
            foreach (var c in text) if (c == '\n') lines++;
            return Mathf.Clamp(lines, MinTextLines, MaxTextLines);
        }

        private void DrawFontPopup(Rect position, Material mat, string id, List<Font> fonts)
        {
            var fontPropName = $"_FontIndex{id}";
            if (!mat.HasProperty(fontPropName)) return;

            var currentGuid = MaterialFonts.GetLayerFontGuid(mat, id);
            var currentIndex = MaterialFonts.IndexOfFontGuid(fonts, currentGuid);
            var hasUnresolved = currentIndex < 0 && !string.IsNullOrEmpty(currentGuid);

            var slotCount = fonts.Count == 0 ? 1 : fonts.Count;
            var optionCount = slotCount + (hasUnresolved ? 1 : 0);
            var options = new string[optionCount];
            var values = new int[optionCount];

            if (fonts.Count == 0)
            {
                options[0] = "(None)";
                values[0] = -1;
            }
            else
            {
                for (var i = 0; i < fonts.Count; i++)
                {
                    options[i] = fonts[i] != null ? fonts[i].name : "(None)";
                    values[i] = i;
                }
            }

            if (hasUnresolved)
            {
                options[^1] = "(missing)";
                values[^1] = -1;
            }

            var popupValue = currentIndex >= 0 ? currentIndex : -1;

            EditorGUI.BeginChangeCheck();
            var newValue = EditorGUI.IntPopup(position, "Font", popupValue, options, values);
            if (!EditorGUI.EndChangeCheck()) return;
            if (newValue < 0 || newValue >= fonts.Count) return;

            MaterialFonts.SetLayerFont(mat, id, fonts[newValue], fonts);
        }

        // Drawer must be applied to slot-suffixed properties; non-suffixed names fall back to slot 0 with a warning.
        public static string GetIdFromPropertyName(string propName)
        {
            var i = propName.Length - 1;
            while (i >= 0 && char.IsDigit(propName[i])) i--;
            if (i < propName.Length - 1)
                return propName[(i + 1)..];

            Debug.LogWarning($"[Typography] Property '{propName}' has no numeric suffix; defaulting to slot 0. Was the drawer applied to the wrong property?");
            return "0";
        }

        public static string GetText(Material mat, string id) => mat.GetTag(TagPrefix + id, false, "");

        private static void SaveText(Material mat, string id, string text)
        {
            Undo.RecordObject(mat, "Change Text");
            mat.SetOverrideTag(TagPrefix + id, text);
            EditorUtility.SetDirty(mat);
        }

        public static List<string> GetAllTexts(Material mat)
        {
            var texts = new List<string>();
            var lastNonEmpty = -1;

            for (var i = 0; i < Pipeline.LayerCount; i++)
                if (!string.IsNullOrEmpty(GetText(mat, i.ToString())))
                    lastNonEmpty = i;

            for (var i = 0; i <= lastNonEmpty; i++)
                texts.Add(GetText(mat, i.ToString()) ?? "");

            return texts;
        }

        public static List<int> GetAllFontIndices(Material mat, int textCount)
        {
            var indices = new List<int>();
            for (var i = 0; i < textCount; i++)
            {
                var propName = $"_FontIndex{i}";
                indices.Add(mat.HasProperty(propName) ? mat.GetInt(propName) : 0);
            }
            return indices;
        }
    }
}

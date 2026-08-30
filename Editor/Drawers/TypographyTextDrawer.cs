using Typography.Editor.Core;
using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Drawers
{
    public class TypographyTextDrawer : MaterialPropertyDrawer
    {
        private const string TagPrefix = "_Typography_Text_";
        private const int MinTextLines = 1;
        private const int MaxTextLines = 5;
        private static readonly string[] TextTags = BuildTextTags();

        private static float RowHeight => EditorGUIUtility.singleLineHeight;
        private const float ButtonWidth = 50f;

        public TypographyTextDrawer() { }
        public TypographyTextDrawer(string unused) { }

        public override void OnGUI(Rect position, MaterialProperty prop, GUIContent label, MaterialEditor editor)
        {
            var mat = (Material)prop.targets[0];
            var id = GetLayerIndexFromPropertyName(prop.name);
            DrawTextMode(position, mat, id, label);
        }

        public override float GetPropertyHeight(MaterialProperty prop, string label, MaterialEditor editor)
        {
            Thry.ThryEditor.ShaderProperty.RegisterDrawer(this);
            if (prop.targets.Length == 0 || prop.targets[0] is not Material mat)
                return RowHeight * 2 + 2f;
            var id = GetLayerIndexFromPropertyName(prop.name);
            var text = GetText(mat, id);
            return RowHeight * GetVisibleLineCount(text) + RowHeight + 4f;
        }

        private void DrawTextMode(Rect position, Material mat, int id, GUIContent label)
        {
            var text = GetText(mat, id);
            var fonts = MaterialFonts.GetCatalog(mat);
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

            using (new EditorGUI.DisabledScope(!fonts.HasAnyFont || busy))
            {
                if (GUI.Button(buttonRect, "Gen"))
                    Pipeline.Generate(mat);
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

        private void DrawFontPopup(Rect position, Material mat, int id, FontCatalog fonts)
        {
            var currentGuid = MaterialFonts.GetLayerFontGuid(mat, id);
            var currentIndex = fonts.IndexOfGuid(currentGuid);
            var hasUnresolved = currentIndex < 0 && !string.IsNullOrEmpty(currentGuid);
            var options = hasUnresolved ? fonts.PopupOptionsWithMissing : fonts.PopupOptions;
            var values = hasUnresolved ? fonts.PopupValuesWithMissing : fonts.PopupValues;

            var popupValue = currentIndex >= 0 ? currentIndex : hasUnresolved ? -2 : -1;

            EditorGUI.BeginChangeCheck();
            var newValue = EditorGUI.IntPopup(position, "Font", popupValue, options, values);
            if (!EditorGUI.EndChangeCheck()) return;
            if (newValue == -1)
            {
                MaterialFonts.SetLayerFont(mat, id, null);
                return;
            }
            if (newValue < 0 || newValue >= fonts.Count) return;

            MaterialFonts.SetLayerFont(mat, id, fonts.Entries[newValue].Font);
        }

        // Drawer must be applied to slot-suffixed properties; non-suffixed names fall back to slot 0 with a warning.
        public static int GetLayerIndexFromPropertyName(string propName)
        {
            var i = propName.Length - 1;
            while (i >= 0 && propName[i] >= '0' && propName[i] <= '9') i--;
            if (i < propName.Length - 1)
            {
                var value = 0;
                for (var n = i + 1; n < propName.Length; n++)
                    value = value * 10 + propName[n] - '0';
                return value;
            }

            Debug.LogWarning($"[Typography] Property '{propName}' has no numeric suffix; defaulting to slot 0. Was the drawer applied to the wrong property?");
            return 0;
        }

        public static string GetText(Material mat, int id) => mat.GetTag(GetTextTag(id), false, "");

        private static void SaveText(Material mat, int id, string text)
        {
            Undo.RecordObject(mat, "Change Text");
            mat.SetOverrideTag(GetTextTag(id), text);
            EditorUtility.SetDirty(mat);
        }

        private static string[] BuildTextTags()
        {
            var tags = new string[Pipeline.LayerCount];
            for (var i = 0; i < tags.Length; i++)
                tags[i] = TagPrefix + i;
            return tags;
        }

        private static string GetTextTag(int id)
            => id >= 0 && id < TextTags.Length ? TextTags[id] : TagPrefix + id;

    }
}

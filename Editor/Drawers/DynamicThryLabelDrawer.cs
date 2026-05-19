using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Drawers
{
    // Place immediately after m_end_<group>N to override the group header label with text/image content.
    public class DynamicThryLabelDrawer : MaterialPropertyDrawer
    {
        private static GUIStyle _labelStyle;
        private static GUIStyle LabelStyle
        {
            get
            {
                // Match Thry's flatHeader style (Styles.cs): 12pt MiddleLeft so overlay aligns with native foldout text.
                _labelStyle ??= new GUIStyle(EditorStyles.label)
                {
                    fontSize = 12,
                    alignment = TextAnchor.MiddleLeft,
                };
                return _labelStyle;
            }
        }

        public DynamicThryLabelDrawer() { }
        public DynamicThryLabelDrawer(string unused) { }

        public override float GetPropertyHeight(MaterialProperty prop, string label, MaterialEditor editor)
        {
            return -2f;
        }

        public override void OnGUI(Rect position, MaterialProperty prop, GUIContent label, MaterialEditor editor)
        {
            if (editor?.target is not Material mat)
                return;

            var id = TextDrawer.GetIdFromPropertyName(prop.name);
            var isImage = prop.name.StartsWith("_ImageLabel");
            var displayLabel = isImage
                ? GetImageDisplayLabel(mat, id, label.text)
                : GetTextDisplayLabel(mat, id, label.text);

            var headerRect = Thry.ThryEditor.DrawingData.LastGuiObjectHeaderRect;
            var labelRect = new Rect(headerRect.x + 36f, headerRect.y, headerRect.width - 80f, headerRect.height);

            var labelColor = GetLayerLabelColor(mat, id, isImage);
            var style = LabelStyle;
            style.normal.textColor = labelColor;
            style.hover.textColor = labelColor;
            style.focused.textColor = labelColor;
            style.active.textColor = labelColor;

            GUI.Label(labelRect, displayLabel, style);
            GUILayout.Space(-EditorGUIUtility.standardVerticalSpacing);
        }

        // Pulls _TextColorN / _ImageColorN and bumps luminance for legibility on Thry's dark header.
        private static Color GetLayerLabelColor(Material mat, string id, bool isImage)
        {
            var propName = isImage ? $"_ImageColor{id}" : $"_TextColor{id}";
            if (!mat.HasProperty(propName))
                return Color.white;

            var c = mat.GetColor(propName);
            c.r = Mathf.Clamp01(c.r);
            c.g = Mathf.Clamp01(c.g);
            c.b = Mathf.Clamp01(c.b);
            // Rec.601 luminance — boost dark colors so they stay readable on Thry's dark header.
            const float minLum = 0.55f;
            var lum = c.r * 0.299f + c.g * 0.587f + c.b * 0.114f;
            if (lum < minLum)
            {
                var k = minLum / Mathf.Max(lum, 0.001f);
                c.r = Mathf.Min(1f, c.r * k);
                c.g = Mathf.Min(1f, c.g * k);
                c.b = Mathf.Min(1f, c.b * k);
            }
            c.a = 1f;
            return c;
        }

        private static string GetTextDisplayLabel(Material mat, string id, string fallback)
        {
            var textContent = TextDrawer.GetText(mat, id);
            return string.IsNullOrEmpty(textContent?.Trim()) ? fallback : TruncateText(textContent, 50);
        }

        private static string GetImageDisplayLabel(Material mat, string id, string fallback)
        {
            var texPropName = $"_ImageTexture{id}";
            var tex = mat.HasProperty(texPropName) ? mat.GetTexture(texPropName) : null;
            return tex != null ? tex.name : fallback;
        }

        private static string TruncateText(string text, int maxLength)
        {
            var singleLine = text.Replace("\n", " ").Replace("\r", "").Trim();
            return singleLine.Length <= maxLength ? singleLine : singleLine[..(maxLength - 3)] + "...";
        }
    }
}

using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Drawers
{
    // The GrabPass strip condition reads _UseN/_BlendModeN directly in the
    // shader. This drawer intentionally owns no derived material state.
    public class TypographyBlendModeDrawer : MaterialPropertyDrawer
    {
        private static readonly string[] Options = { "Normal", "Multiply", "Screen", "Overlay", "Add", "Invert" };
        private static readonly int[] Values = { 0, 1, 2, 3, 4, 5 };

        public TypographyBlendModeDrawer() { }
        public TypographyBlendModeDrawer(string unused) { }

        public override void OnGUI(Rect position, MaterialProperty prop, GUIContent label, MaterialEditor editor)
        {
            // Use floatValue (read+write) — MaterialProperty.intValue setter is unreliable
            // for Int-typed shader properties under Thry's draw flow.
            var current = (int)prop.floatValue;
            EditorGUI.BeginChangeCheck();
            var next = EditorGUI.IntPopup(position, label.text, current, Options, Values);
            if (EditorGUI.EndChangeCheck())
                prop.floatValue = next;
        }
    }
}

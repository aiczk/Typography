using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Drawers
{
    public class TypographyAlignmentDrawer : MaterialPropertyDrawer
    {
        private static readonly string[] Options = { "Left", "Center", "Right" };
        private static readonly int[] Values = { 1, 0, 2 };

        public TypographyAlignmentDrawer() { }
        public TypographyAlignmentDrawer(string unused) { }

        public override void OnGUI(Rect position, MaterialProperty prop, GUIContent label, MaterialEditor editor)
        {
            var controlId = GUIUtility.GetControlID(FocusType.Keyboard, position);
            var fieldRect = EditorGUI.PrefixLabel(position, controlId, label);
            var current = prop.hasMixedValue
                ? -1
                : ToIndex((int)prop.floatValue);

            EditorGUI.BeginChangeCheck();
            var selected = GUI.Toolbar(fieldRect, current, Options);
            if (EditorGUI.EndChangeCheck() && selected >= 0)
                prop.floatValue = Values[selected];
        }

        public override float GetPropertyHeight(MaterialProperty prop, string label, MaterialEditor editor)
        {
            Thry.ThryEditor.ShaderProperty.RegisterDrawer(this);
            return base.GetPropertyHeight(prop, label, editor);
        }

        private static int ToIndex(int value)
        {
            switch (value)
            {
                case 1: return 0;
                case 0: return 1;
                case 2: return 2;
                default: return -1;
            }
        }
    }
}

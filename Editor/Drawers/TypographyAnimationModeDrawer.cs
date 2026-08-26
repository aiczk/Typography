using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Drawers
{
    // Unity's inline [Enum(name,value,...)] drawer caps at 7 pairs; the 11 CCPW
    // animation modes exceed it. This IntPopup has no such limit.
    public class TypographyAnimationModeDrawer : MaterialPropertyDrawer
    {
        private static readonly string[] Options =
        {
            "Explosive", "Direction Axis", "Cone Axis", "Viscouse", "Twirl",
            "Twirly", "Vortex", "Fire", "Jet Sideways", "Fractal Omni", "Fractal Uni"
        };
        private static readonly int[] Values = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };

        public TypographyAnimationModeDrawer() { }
        public TypographyAnimationModeDrawer(string unused) { }

        public override void OnGUI(Rect position, MaterialProperty prop, GUIContent label, MaterialEditor editor)
        {
            var current = (int)prop.floatValue;
            EditorGUI.BeginChangeCheck();
            var next = EditorGUI.IntPopup(position, label.text, current, Options, Values);
            if (EditorGUI.EndChangeCheck())
                prop.floatValue = next;
        }
    }
}

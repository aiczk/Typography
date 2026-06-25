using Typography.Editor.Core;
using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Drawers
{
    // Wraps the blend-mode enum picker and side-effects _TextBlendPassUse so Thry can strip
    // the GrabPass when no layer uses a non-Normal blend mode.
    public class BlendModeDrawer : MaterialPropertyDrawer
    {
        private static readonly string[] Options = { "Normal", "Multiply", "Screen", "Overlay", "Add", "Invert" };
        private static readonly int[] Values = { 0, 1, 2, 3, 4, 5 };
        private static readonly int TextBlendPassUseId = Shader.PropertyToID("_TextBlendPassUse");

        public BlendModeDrawer() { }
        public BlendModeDrawer(string unused) { }

        public override void OnGUI(Rect position, MaterialProperty prop, GUIContent label, MaterialEditor editor)
        {
            // Use floatValue (read+write) — MaterialProperty.intValue setter is unreliable
            // for Int-typed shader properties under Thry's draw flow.
            var current = (int)prop.floatValue;
            EditorGUI.BeginChangeCheck();
            var next = EditorGUI.IntPopup(position, label.text, current, Options, Values);
            if (!EditorGUI.EndChangeCheck()) return;

            prop.floatValue = next;
            foreach (var target in prop.targets)
                if (target is Material mat)
                    SyncBlendPassUse(mat);
        }

        public static void SyncBlendPassUse(Material mat)
        {
            if (mat == null || !mat.HasProperty(TextBlendPassUseId)) return;
            var any = false;
            for (var i = 0; i < Pipeline.LayerCount; i++)
            {
                var name = $"_BlendMode{i}";
                if (mat.HasProperty(name) && mat.GetInt(name) > 0) { any = true; break; }
            }
            Undo.RecordObject(mat, "Sync TextBlendPassUse");
            mat.SetInt(TextBlendPassUseId, any ? 1 : 0);
            EditorUtility.SetDirty(mat);
        }
    }
}

using System.Collections.Generic;
using Typography.Editor.Core;
using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Drawers
{
    public class BakedCurveDrawer : MaterialPropertyDrawer
    {
        private const string TagPrefix = "_Typography_Curve_";
        private const string PropPrefix = "_Curve";
        private const int SampleCount = 8;

        // Reuse one curve instance across repaints — EditorGUI.CurveField grows an internal preview cache per distinct instance.
        private static readonly Dictionary<string, CachedCurve> CurveCache = new();

        private class CachedCurve
        {
            public AnimationCurve Curve;
            public string RawJson;
        }

        public BakedCurveDrawer() { }
        public BakedCurveDrawer(string unused) { }

        public override float GetPropertyHeight(MaterialProperty prop, string label, MaterialEditor editor)
        {
            return EditorGUIUtility.singleLineHeight;
        }

        public override void OnGUI(Rect position, MaterialProperty prop, GUIContent label, MaterialEditor editor)
        {
            if (editor?.target is not Material mat)
                return;

            var axisAndId = GetAxisAndIdFromPropertyName(prop.name);
            if (string.IsNullOrEmpty(axisAndId))
                return;

            var cached = GetOrLoadCached(mat, axisAndId);

            EditorGUI.BeginChangeCheck();
            var curve = EditorGUI.CurveField(position, label, cached.Curve);
            if (!EditorGUI.EndChangeCheck())
                return;

            Undo.RecordObject(mat, "Change Curve");
            SaveCurve(mat, axisAndId, curve);
            BakeCurveToVectors(mat, axisAndId, curve);
            EditorUtility.SetDirty(mat);
            cached.Curve = curve;
            cached.RawJson = mat.GetTag(TagPrefix + axisAndId, false, "");
        }

        private static string GetAxisAndIdFromPropertyName(string propName)
        {
            return propName.StartsWith(PropPrefix) ? propName[PropPrefix.Length..] : null;
        }

        private static AnimationCurve CreateDefaultCurve() => AnimationCurve.Constant(0, 1, 0);

        private static CachedCurve GetOrLoadCached(Material mat, string axisAndId)
        {
            var raw = mat.GetTag(TagPrefix + axisAndId, false, "");
            var key = $"{AssetPaths.GetMaterialKey(mat)}/{axisAndId}";

            if (CurveCache.TryGetValue(key, out var cached))
            {
                if (cached.RawJson != raw)
                {
                    cached.RawJson = raw;
                    cached.Curve = ParseCurve(raw);
                }
                return cached;
            }

            cached = new CachedCurve { RawJson = raw, Curve = ParseCurve(raw) };
            CurveCache[key] = cached;
            return cached;
        }

        private static AnimationCurve ParseCurve(string json)
        {
            if (string.IsNullOrEmpty(json))
                return CreateDefaultCurve();

            try
            {
                var wrapper = JsonUtility.FromJson<CurveWrapper>(json);
                return wrapper?.curve ?? CreateDefaultCurve();
            }
            catch
            {
                return CreateDefaultCurve();
            }
        }

        private static void SaveCurve(Material mat, string axisAndId, AnimationCurve curve)
        {
            var wrapper = new CurveWrapper { curve = curve };
            var json = JsonUtility.ToJson(wrapper);
            mat.SetOverrideTag(TagPrefix + axisAndId, json);
        }

        private static void BakeCurveToVectors(Material mat, string axisAndId, AnimationCurve curve)
        {
            // 8-sample DFT → DC + 3 (cos,sin) pairs + Nyquist (cos) = 8 reals, fits existing storage.
            // Reconstruction is C∞ and periodic, so the t=0/t=1 wrap kink is impossible.
            var samples = new float[SampleCount];
            for (var i = 0; i < SampleCount; i++)
                samples[i] = curve.Evaluate(i / (float)SampleCount);

            var fc = ComputeFourierCoefficients(samples);

            var data0 = new Vector4(fc[0], fc[1], fc[2], fc[3]);
            var data1 = new Vector4(fc[4], fc[5], fc[6], fc[7]);

            var propData0 = $"_CurveData{axisAndId}_0";
            var propData1 = $"_CurveData{axisAndId}_1";

            if (mat.HasProperty(propData0))
                mat.SetVector(propData0, data0);
            if (mat.HasProperty(propData1))
                mat.SetVector(propData1, data1);

            UpdateCurveCenter(mat, axisAndId, fc[0]);
        }

        private static float[] ComputeFourierCoefficients(float[] samples)
        {
            var n = samples.Length;
            var invN = 1f / n;
            var twoInvN = 2f / n;

            var a0 = 0f;
            for (var i = 0; i < n; i++) a0 += samples[i];
            a0 *= invN;

            var a4 = 0f;
            for (var i = 0; i < n; i++) a4 += (i & 1) == 0 ? samples[i] : -samples[i];
            a4 *= invN;

            float a1 = 0f, b1 = 0f, a2 = 0f, b2 = 0f, a3 = 0f, b3 = 0f;
            for (var i = 0; i < n; i++)
            {
                var s = samples[i];
                var w = 2f * Mathf.PI * i / n;
                a1 += s * Mathf.Cos(w);     b1 += s * Mathf.Sin(w);
                a2 += s * Mathf.Cos(2 * w); b2 += s * Mathf.Sin(2 * w);
                a3 += s * Mathf.Cos(3 * w); b3 += s * Mathf.Sin(3 * w);
            }
            a1 *= twoInvN; b1 *= twoInvN;
            a2 *= twoInvN; b2 *= twoInvN;
            a3 *= twoInvN; b3 *= twoInvN;

            return new[] { a0, a1, b1, a2, b2, a3, b3, a4 };
        }

        private static void UpdateCurveCenter(Material mat, string axisAndId, float a0)
        {
            if (axisAndId.Length < 2) return;

            var axis = axisAndId[0];
            var id = axisAndId[1..];

            var propCenter = $"_CurveCenter{id}";
            if (!mat.HasProperty(propCenter)) return;

            var normalizedAverage = a0 * 2.0f - 1.0f;
            var center = mat.GetVector(propCenter);
            switch (axis)
            {
                case 'X': center.x = normalizedAverage; break;
                case 'Y': center.y = normalizedAverage; break;
                case 'Z': center.z = normalizedAverage; break;
            }
            mat.SetVector(propCenter, center);
        }

        [System.Serializable]
        private class CurveWrapper
        {
            public AnimationCurve curve;
        }
    }
}

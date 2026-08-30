using System.Collections.Generic;
using System.Runtime.CompilerServices;
using Typography.Editor.Core;
using UnityEditor;
using UnityEngine;

namespace Typography.Editor.Drawers
{
    public class TypographyBakedCurveDrawer : MaterialPropertyDrawer
    {
        private const string TagPrefix = "_Typography_Curve_";
        private const string PropPrefix = "_Curve";
        private const int SampleCount = 8;

        // Reuse one curve instance across repaints — EditorGUI.CurveField grows an internal preview cache per distinct instance.
        private static readonly ConditionalWeakTable<Material, MaterialCurveCache> CurveCache = new();
        private static readonly Dictionary<string, CurveDescriptor> DescriptorCache = new();

        private sealed class MaterialCurveCache
        {
            public readonly Dictionary<CurveDescriptor, CachedCurve> Curves = new();
        }

        private sealed class CurveDescriptor
        {
            public string TagName;
            public int Data0Id;
            public int Data1Id;
        }

        private class CachedCurve
        {
            public AnimationCurve Curve;
            public string RawJson;
            public Vector4 BackingData0;
            public Vector4 BackingData1;
        }

        public TypographyBakedCurveDrawer() { }
        public TypographyBakedCurveDrawer(string unused) { }

        public override float GetPropertyHeight(MaterialProperty prop, string label, MaterialEditor editor)
        {
            Thry.ThryEditor.ShaderProperty.RegisterDrawer(this);
            return EditorGUIUtility.singleLineHeight;
        }

        public override void OnGUI(Rect position, MaterialProperty prop, GUIContent label, MaterialEditor editor)
        {
            if (editor?.target is not Material mat)
                return;

            var descriptor = GetDescriptor(prop.name);
            if (descriptor == null)
                return;

            var cached = GetOrLoadCached(mat, descriptor);

            EditorGUI.BeginChangeCheck();
            var curve = EditorGUI.CurveField(position, label, cached.Curve);
            if (!EditorGUI.EndChangeCheck())
                return;

            Undo.RecordObject(mat, "Change Curve");
            SaveCurve(mat, descriptor, curve);
            BakeCurveToVectors(mat, descriptor, curve);
            EditorUtility.SetDirty(mat);
            cached.Curve = curve;
            cached.RawJson = mat.GetTag(descriptor.TagName, false, "");
            GetBackingData(mat, descriptor, out cached.BackingData0, out cached.BackingData1);
        }

        private static CurveDescriptor GetDescriptor(string propName)
        {
            if (DescriptorCache.TryGetValue(propName, out var descriptor))
                return descriptor;
            if (!propName.StartsWith(PropPrefix) || propName.Length == PropPrefix.Length)
                return null;

            var axisAndId = propName[PropPrefix.Length..];
            descriptor = new CurveDescriptor
            {
                TagName = TagPrefix + axisAndId,
                Data0Id = Shader.PropertyToID($"_CurveData{axisAndId}_0"),
                Data1Id = Shader.PropertyToID($"_CurveData{axisAndId}_1"),
            };
            DescriptorCache.Add(propName, descriptor);
            return descriptor;
        }

        private static AnimationCurve CreateDefaultCurve(Vector4 data0, Vector4 data1)
        {
            // The backing Fourier vectors are the shader's source of truth. This
            // preserves both constant defaults (notably Particler Size = 1) and
            // any values written by tools that do not create the JSON UI tag.
            var keys = new Keyframe[SampleCount + 1];
            for (var i = 0; i <= SampleCount; i++)
            {
                var sampleIndex = i % SampleCount;
                var t = i / (float)SampleCount;
                var w = 2f * Mathf.PI * sampleIndex / SampleCount;
                var value = data0.x
                    + data0.y * Mathf.Cos(w) + data0.z * Mathf.Sin(w)
                    + data0.w * Mathf.Cos(2f * w) + data1.x * Mathf.Sin(2f * w)
                    + data1.y * Mathf.Cos(3f * w) + data1.z * Mathf.Sin(3f * w)
                    + data1.w * Mathf.Cos(4f * w);
                keys[i] = new Keyframe(t, value);
            }
            return new AnimationCurve(keys)
            {
                preWrapMode = WrapMode.Loop,
                postWrapMode = WrapMode.Loop,
            };
        }

        private static CachedCurve GetOrLoadCached(Material mat, CurveDescriptor descriptor)
        {
            var raw = mat.GetTag(descriptor.TagName, false, "");
            var materialCache = GetMaterialCurveCache(mat);
            GetBackingData(mat, descriptor, out var data0, out var data1);

            if (materialCache.Curves.TryGetValue(descriptor, out var cached))
            {
                if (cached.RawJson != raw
                    || !VectorsApproximately(cached.BackingData0, data0)
                    || !VectorsApproximately(cached.BackingData1, data1))
                {
                    cached.RawJson = raw;
                    cached.BackingData0 = data0;
                    cached.BackingData1 = data1;
                    cached.Curve = ParseCurve(raw, data0, data1);
                }
                return cached;
            }

            cached = new CachedCurve
            {
                RawJson = raw,
                BackingData0 = data0,
                BackingData1 = data1,
                Curve = ParseCurve(raw, data0, data1),
            };
            materialCache.Curves.Add(descriptor, cached);
            return cached;
        }

        private static MaterialCurveCache GetMaterialCurveCache(Material mat)
        {
            if (CurveCache.TryGetValue(mat, out var cache))
                return cache;
            cache = new MaterialCurveCache();
            CurveCache.Add(mat, cache);
            return cache;
        }

        private static AnimationCurve ParseCurve(string json, Vector4 data0, Vector4 data1)
        {
            if (string.IsNullOrEmpty(json))
                return CreateDefaultCurve(data0, data1);

            try
            {
                var wrapper = JsonUtility.FromJson<CurveWrapper>(json);
                if (wrapper?.curve == null)
                    return CreateDefaultCurve(data0, data1);

                // JSON retains editable keyframes, but the Fourier vectors are
                // what the shader actually renders. Paste/Reset/Undo and tools
                // can update them without touching the tag, so stale JSON must
                // never overwrite a newer backing value.
                ComputeBackingData(wrapper.curve, out var jsonData0, out var jsonData1);
                return VectorsApproximately(jsonData0, data0)
                    && VectorsApproximately(jsonData1, data1)
                        ? wrapper.curve
                        : CreateDefaultCurve(data0, data1);
            }
            catch
            {
                return CreateDefaultCurve(data0, data1);
            }
        }

        private static void GetBackingData(Material mat, CurveDescriptor descriptor, out Vector4 data0, out Vector4 data1)
        {
            data0 = mat.HasProperty(descriptor.Data0Id) ? mat.GetVector(descriptor.Data0Id) : Vector4.zero;
            data1 = mat.HasProperty(descriptor.Data1Id) ? mat.GetVector(descriptor.Data1Id) : Vector4.zero;
        }

        private static void SaveCurve(Material mat, CurveDescriptor descriptor, AnimationCurve curve)
        {
            var wrapper = new CurveWrapper { curve = curve };
            var json = JsonUtility.ToJson(wrapper);
            mat.SetOverrideTag(descriptor.TagName, json);
        }

        private static void BakeCurveToVectors(Material mat, CurveDescriptor descriptor, AnimationCurve curve)
        {
            ComputeBackingData(curve, out var data0, out var data1);

            if (mat.HasProperty(descriptor.Data0Id))
                mat.SetVector(descriptor.Data0Id, data0);
            if (mat.HasProperty(descriptor.Data1Id))
                mat.SetVector(descriptor.Data1Id, data1);
        }

        private static void ComputeBackingData(AnimationCurve curve, out Vector4 data0, out Vector4 data1)
        {
            // 8-sample DFT → DC + 3 (cos,sin) pairs + Nyquist (cos) = 8 reals.
            // Reconstruction is C∞ and periodic, so the t=0/t=1 wrap kink is impossible.
            var samples = new float[SampleCount];
            for (var i = 0; i < SampleCount; i++)
                samples[i] = curve.Evaluate(i / (float)SampleCount);

            var fc = ComputeFourierCoefficients(samples);
            data0 = new Vector4(fc[0], fc[1], fc[2], fc[3]);
            data1 = new Vector4(fc[4], fc[5], fc[6], fc[7]);
        }

        private static bool VectorsApproximately(Vector4 a, Vector4 b)
        {
            var scale = Mathf.Max(1f, Mathf.Max(a.sqrMagnitude, b.sqrMagnitude));
            return (a - b).sqrMagnitude <= 1e-10f * scale;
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

        [System.Serializable]
        private class CurveWrapper
        {
            public AnimationCurve curve;
        }
    }
}

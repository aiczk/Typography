#ifndef TYPOGRAPHY_CORE_INCLUDED
#define TYPOGRAPHY_CORE_INCLUDED

#include "Constants.hlsl"
#include "Noise.hlsl"

static const float3x3 IDENTITY_MATRIX3 = float3x3(1,0,0, 0,1,0, 0,0,1);

// _VRChatMirrorMode is injected by VRChat at runtime; in non-VRC contexts the
// uniform stays 0 (Unity default), so is_vr() falls back to stereo macro detection.
uniform float _VRChatMirrorMode;

inline uint pack_f16x2(float a, float b)
{
    return f32tof16(a) | (f32tof16(b) << 16);
}

inline float2 unpack_f16x2(uint packed)
{
    return float2(f16tof32(packed), f16tof32(packed >> 16));
}

inline uint2 pack_f16x4(float4 v)
{
    return uint2(
        f32tof16(v.x) | (f32tof16(v.y) << 16),
        f32tof16(v.z) | (f32tof16(v.w) << 16)
    );
}

inline float4 unpack_f16x4(uint2 packed)
{
    return float4(
        f16tof32(packed.x), f16tof32(packed.x >> 16),
        f16tof32(packed.y), f16tof32(packed.y >> 16)
    );
}

inline half median(half3 rgb)
{
    return max(min(rgb.r, rgb.g), min(max(rgb.r, rgb.g), rgb.b));
}

inline float linearStep(float a, float b, float x)
{
    return saturate((x - a) / (b - a));
}

// Quintic smootherstep (Perlin): C2-continuous at t=0,1 (zero 1st & 2nd derivatives).
// Worth the +2 ALU vs cubic for animation boundaries that need clean derivatives.
inline float ease_smooth(float t)
{
    return t * t * t * (t * (t * 6.0 - 15.0) + 10.0);
}

inline float ease_out_cubic(float t)
{
    float f = 1.0 - t;
    return 1.0 - f * f * f;
}

// Unity ZXY intrinsic order: R = Ry * Rx * Rz (applies Z -> X -> Y).
float3x3 rotation_matrix(float3 rotation)
{
    float sx, cx, sy, cy, sz, cz;
    sincos(rotation.x, sx, cx);
    sincos(rotation.y, sy, cy);
    sincos(rotation.z, sz, cz);
    return float3x3(
        cy * cz + sy * sx * sz,  -cy * sz + sy * sx * cz, sy * cx,
        cx * sz,                  cx * cz,                -sx,
        -sy * cz + cy * sx * sz,  sy * sz + cy * sx * cz, cy * cx
    );
}

inline bool has_rotation(float3 rotation_vector)
{
    return dot(rotation_vector, rotation_vector) > EPSILON;
}

inline float2 rotate2d(float2 v, float angle)
{
    float s, c; sincos(angle, s, c);
    return float2(c * v.x - s * v.y, s * v.x + c * v.y);
}

inline float3x3 build_rotation_scale_matrix(float3x3 rot, float3 scale)
{
    return float3x3(
        rot._m00 * scale.x, rot._m01 * scale.y, rot._m02 * scale.z,
        rot._m10 * scale.x, rot._m11 * scale.y, rot._m12 * scale.z,
        rot._m20 * scale.x, rot._m21 * scale.y, rot._m22 * scale.z);
}

inline float3 get_camera_position()
{
    #if UNITY_SINGLE_PASS_STEREO
        return (unity_StereoWorldSpaceCameraPos[0] + unity_StereoWorldSpaceCameraPos[1]) * 0.5;
    #else
        return _WorldSpaceCameraPos;
    #endif
}

inline bool is_vr()
{
    #if defined(UNITY_SINGLE_PASS_STEREO) || defined(UNITY_STEREO_INSTANCING_ENABLED) || defined(UNITY_STEREO_MULTIVIEW_ENABLED)
        return true;
    #else
        return _VRChatMirrorMode == VRCHAT_MIRROR_VR;
    #endif
}

// SPS uses a double-wide RT — halve _ScreenParams.x for per-eye aspect.
inline float get_screen_aspect()
{
    #if defined(UNITY_SINGLE_PASS_STEREO)
        return (_ScreenParams.x * 0.5) / _ScreenParams.y;
    #else
        return _ScreenParams.x / _ScreenParams.y;
    #endif
}

// custom_cam_pos is in the Renderer's mesh-local frame (no unity_ObjectToWorld
// applied downstream), but unity_StereoWorldSpaceCameraPos is in world space.
// The Renderer typically carries a large uniform scale (Prefab default 10000),
// so adding the world-space eye offset directly would over-shoot by that scale
// factor and produce per-eye disparity the brain can't fuse. unity_WorldToObject
// brings the offset into the same frame as custom_cam_pos.
inline float3 apply_vr_eye_offset(float3 custom_cam_pos)
{
    #if defined(UNITY_SINGLE_PASS_STEREO) || defined(UNITY_STEREO_INSTANCING_ENABLED) || defined(UNITY_STEREO_MULTIVIEW_ENABLED)
        float3 head_center = (unity_StereoWorldSpaceCameraPos[0] + unity_StereoWorldSpaceCameraPos[1]) * 0.5;
        float3 eye_pos = unity_StereoWorldSpaceCameraPos[unity_StereoEyeIndex];
        float3 eye_offset_world = eye_pos - head_center;
        float3 eye_offset_local = mul((float3x3)unity_WorldToObject, eye_offset_world);
        return custom_cam_pos + eye_offset_local;
    #else
        return custom_cam_pos;
    #endif
}

// root_index: 0 = identity, 1-5 = root 0-4. Caller declares _RootPosition0..4, _RootRotation0..4, _RootScale0..4.
// Matrix is built per-vertex from rotation/scale so Animator-driven changes propagate (no editor-time bake).
#define GET_ROOT_TRANSFORM(root_index, root_matrix, root_pos) \
{ \
    [branch] switch(root_index) { \
        case 1: root_matrix = build_rotation_scale_matrix(rotation_matrix(_RootRotation0.xyz * DEG2_RAD), _RootScale0.xyz); root_pos = _RootPosition0.xyz; break; \
        case 2: root_matrix = build_rotation_scale_matrix(rotation_matrix(_RootRotation1.xyz * DEG2_RAD), _RootScale1.xyz); root_pos = _RootPosition1.xyz; break; \
        case 3: root_matrix = build_rotation_scale_matrix(rotation_matrix(_RootRotation2.xyz * DEG2_RAD), _RootScale2.xyz); root_pos = _RootPosition2.xyz; break; \
        case 4: root_matrix = build_rotation_scale_matrix(rotation_matrix(_RootRotation3.xyz * DEG2_RAD), _RootScale3.xyz); root_pos = _RootPosition3.xyz; break; \
        case 5: root_matrix = build_rotation_scale_matrix(rotation_matrix(_RootRotation4.xyz * DEG2_RAD), _RootScale4.xyz); root_pos = _RootPosition4.xyz; break; \
        default: root_matrix = IDENTITY_MATRIX3; root_pos = float3(0,0,0); break; \
    } \
}

inline float3 apply_root_transform(float3 local_pos, int root_index, float3x3 root_matrix, float3 root_pos)
{
    return mul(root_matrix, local_pos) + root_pos * CM_TO_METER_SCALE;
}

// cam_rot_inv: pre-transposed camera rotation matrix.
inline bool frustum_cull_screen(float3 world_pos, float margin,
    float3 cam_pos, float3x3 cam_rot_inv, float tan_half_fov, float aspect)
{
    float3 relative = world_pos - cam_pos;
    float3 view = mul(cam_rot_inv, relative);
    view.yz = -view.yz;

    if (view.z >= -CULL_EPSILON) return true;

    // Skip bounds check at close range: tan_half_fov*depth collapses to near-zero
    // and false-culls off-axis glyphs when camera sits inside the text z-plane.
    float depth = -view.z;
    if (depth < CULL_NEAR_PLANE) return false;

    float frustum_w = tan_half_fov * aspect * depth + margin;
    float frustum_h = tan_half_fov * depth + margin;

    return abs(view.x) > frustum_w || abs(view.y) > frustum_h;
}

inline bool frustum_cull_world(float3 world_pos, float margin)
{
    float4 clip = mul(UNITY_MATRIX_VP, float4(world_pos, 1.0));
    if (clip.w < CULL_NEAR_PLANE) return false;
    float w = clip.w + margin;
    return clip.x < -w || clip.x > w || clip.y < -w || clip.y > w
        || clip.z < -margin || clip.z > w;
}

// Remaps world-space depth behind the screen-space front range.
float4 project_world_space(float3 world_pos)
{
    float4 clip = mul(UNITY_MATRIX_VP, float4(world_pos, 1.0));
    float ndc_z = clip.z / clip.w;
    #if defined(UNITY_REVERSED_Z)
        float remapped_z = ndc_z * (1.0 - WORLD_SPACE_DEPTH_MIN - DEPTH_SEAM_GAP);
    #else
        float remapped_z = lerp(WORLD_SPACE_DEPTH_MIN + DEPTH_SEAM_GAP, 1.0, ndc_z);
    #endif
    return float4(clip.xy, remapped_z * clip.w, clip.w);
}

// Standard camera coords (Z- forward, Y+ up). Depth compressed into [0, SCREEN_SPACE_DEPTH_MAX].
float4 project_custom_camera(float3 world_pos, float3 cam_pos, float3x3 cam_rot_inv, float tan_half_fov, float aspect)
{
    float3 relative = world_pos - cam_pos;
    float3 view_pos = mul(cam_rot_inv, relative);
    view_pos.yz = -view_pos.yz;
    if (view_pos.z >= -CULL_EPSILON)
        return float4(0, 0, -1, 1);
    float w = -view_pos.z;
    float2 clip;
    clip.x = view_pos.x / (tan_half_fov * aspect);
    clip.y = view_pos.y / tan_half_fov;

    float near = 0.01;
    float far = 1000.0;
    float ndc_z = (far + near - 2.0 * near * far / w) / (far - near);
    float linear_depth = (0.5 + ndc_z * 0.5) * SCREEN_SPACE_DEPTH_MAX;
    #if defined(UNITY_REVERSED_Z)
        float depth = 1.0 - linear_depth;
    #else
        float depth = linear_depth;
    #endif
    return float4(clip.x, clip.y, depth * w, w);
}

#endif

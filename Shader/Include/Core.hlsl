#ifndef TYPOGRAPHY_CORE_INCLUDED
#define TYPOGRAPHY_CORE_INCLUDED

#include "Constants.hlsl"
#include "Noise.hlsl"

static const float3x3 IDENTITY_MATRIX3 = float3x3(1,0,0, 0,1,0, 0,0,1);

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

inline float max_axis_scale_3x3(float3x3 m)
{
    float sx = length(float3(m._m00, m._m10, m._m20));
    float sy = length(float3(m._m01, m._m11, m._m21));
    float sz = length(float3(m._m02, m._m12, m._m22));
    return max(sx, max(sy, sz));
}

inline float max_axis_scale_4x4(float4x4 m)
{
    // sqrt(||A||_1 * ||A||_inf) bounds the spectral norm. Unlike the
    // largest-column shortcut, it remains conservative when ObjectToWorld
    // contains shear from a rotated child under a non-uniformly scaled parent.
    float3 c0 = abs(float3(m._m00, m._m10, m._m20));
    float3 c1 = abs(float3(m._m01, m._m11, m._m21));
    float3 c2 = abs(float3(m._m02, m._m12, m._m22));
    float norm1 = max(c0.x + c0.y + c0.z,
                  max(c1.x + c1.y + c1.z, c2.x + c2.y + c2.z));
    float3 row_sums = c0 + c1 + c2;
    float norm_inf = max(row_sums.x, max(row_sums.y, row_sums.z));
    return sqrt(norm1 * norm_inf);
}

inline float3 get_camera_position()
{
    #if defined(USING_STEREO_MATRICES)
        return (unity_StereoWorldSpaceCameraPos[0] + unity_StereoWorldSpaceCameraPos[1]) * 0.5;
    #else
        return _WorldSpaceCameraPos;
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
    // Test a world-space bounding sphere against the four side planes. Plane
    // equations are derived directly from VP rows, so the radius stays
    // dimensionally correct under perspective projection. Near/far tests are
    // deliberately omitted: clip-space Z conventions differ by backend and
    // this is only a coarse optimization, where false negatives are preferable
    // to incorrectly disappearing geometry.
    float4 p = float4(world_pos, 1.0);
    float4 row0 = float4(UNITY_MATRIX_VP._m00, UNITY_MATRIX_VP._m01, UNITY_MATRIX_VP._m02, UNITY_MATRIX_VP._m03);
    float4 row1 = float4(UNITY_MATRIX_VP._m10, UNITY_MATRIX_VP._m11, UNITY_MATRIX_VP._m12, UNITY_MATRIX_VP._m13);
    float4 row3 = float4(UNITY_MATRIX_VP._m30, UNITY_MATRIX_VP._m31, UNITY_MATRIX_VP._m32, UNITY_MATRIX_VP._m33);
    float4 plane;

    plane = row3 + row0;
    if (dot(plane, p) < -margin * length(plane.xyz)) return true;
    plane = row3 - row0;
    if (dot(plane, p) < -margin * length(plane.xyz)) return true;
    plane = row3 + row1;
    if (dot(plane, p) < -margin * length(plane.xyz)) return true;
    plane = row3 - row1;
    return dot(plane, p) < -margin * length(plane.xyz);
}

// Remaps world-space depth behind the screen-space front range.
float4 project_world_space(float3 world_pos)
{
    float4 clip = mul(UNITY_MATRIX_VP, float4(world_pos, 1.0));
    float ndc_z = clip.z / clip.w;
    #if defined(UNITY_REVERSED_Z)
        float remapped_z = ndc_z * (1.0 - WORLD_SPACE_DEPTH_MIN - DEPTH_SEAM_GAP);
    #else
        // Non-reversed Unity backends are OpenGL-style here, where NDC Z is
        // [-1, 1]. Normalize before reserving the screen-space depth band.
        float depth01 = ndc_z * 0.5 + 0.5;
        float remapped_z = lerp(WORLD_SPACE_DEPTH_MIN + DEPTH_SEAM_GAP, 1.0, depth01);
    #endif
    return float4(clip.xy, remapped_z * clip.w, clip.w);
}

// Standard camera coords (Z- forward, Y+ up). Depth compressed into [0, SCREEN_SPACE_DEPTH_MAX].
// Stereo: HMD per-eye frustums are asymmetric/off-center, so symmetric clip output yields
// divergent per-eye disparity. Map virtual NDC onto a head-anchored screen at a focal
// distance in view space and project through the real per-eye P instead.
float4 project_custom_camera(float3 world_pos, float3 cam_pos, float3x3 cam_rot_inv,
    float tan_half_fov, float aspect, float vr_screen_distance)
{
    float3 relative = world_pos - cam_pos;
    float3 view_pos = mul(cam_rot_inv, relative);
    view_pos.yz = -view_pos.yz;
    if (view_pos.z >= -CULL_EPSILON)
        return float4(0, 0, -1, 1);
    float w = -view_pos.z;

    float near = 0.01;
    float far = 1000.0;
    float ndc_z = (far + near - 2.0 * near * far / w) / (far - near);
    float linear_depth = (0.5 + ndc_z * 0.5) * SCREEN_SPACE_DEPTH_MAX;
    #if defined(UNITY_REVERSED_Z)
        float depth = 1.0 - linear_depth;
    #else
        float depth = linear_depth;
    #endif

    #if defined(USING_STEREO_MATRICES)
        float2 ndc = view_pos.xy / (w * tan_half_fov * float2(aspect, 1.0));
        float3 head_center = (unity_StereoWorldSpaceCameraPos[0] + unity_StereoWorldSpaceCameraPos[1]) * 0.5;
        float eye_sep = distance(unity_StereoWorldSpaceCameraPos[0], unity_StereoWorldSpaceCameraPos[1]);
        // Avatar scaling scales eye separation; IPD normalization keeps apparent size/distance constant.
        float focal = vr_screen_distance * (eye_sep > EPSILON ? eye_sep / VR_REFERENCE_IPD : 1.0);
        float half_h = focal * VR_SCREEN_HALF_TAN;
        float3 head_view = mul(UNITY_MATRIX_V, float4(head_center, 1.0)).xyz;
        // view_pos.y was pre-flipped for the raw-clip RT convention; real view space is y-up.
        float3 screen_view = head_view + float3(ndc.x * half_h * VR_SCREEN_ASPECT, -ndc.y * half_h, -focal);
        float4 o = mul(UNITY_MATRIX_P, float4(screen_view, 1.0));
        o.z = depth * o.w;
        return o;
    #else
        float2 clip;
        clip.x = view_pos.x / (tan_half_fov * aspect);
        clip.y = -view_pos.y * _ProjectionParams.x / tan_half_fov;
        return float4(clip.x, clip.y, depth * w, w);
    #endif
}

#endif

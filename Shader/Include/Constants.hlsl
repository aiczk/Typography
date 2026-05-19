#ifndef TYPOGRAPHY_CONSTANTS_INCLUDED
#define TYPOGRAPHY_CONSTANTS_INCLUDED

#define EPSILON         1e-6
// Looser epsilon for cull tests where world-coord precision matters
// (1e-6 in world space is below f32 precision at ~1000 unit distance).
#define CULL_EPSILON    1e-4
// Near-plane skip threshold (5cm). When camera-to-content distance falls below
// this, the linear frustum bounds (tan_half_fov * depth) collapse to ~margin
// and any off-axis content is falsely culled. Skipping the bounds check at
// close range keeps glyphs visible during camera-center proximity (e.g. VR
// users moving inside the text layer's z-plane).
#define CULL_NEAR_PLANE 0.05
#define UINT16_MAX      65535.0
#define DEG2_RAD        0.017453292519943295
#define HALF_PI         1.5707963267948966
#define PI              3.14159265358979
#define TWO_PI          6.283185307179586
#define GOLDEN_ANGLE    2.3999632297286533
// 1/ln(2) — converts exp(x) to exp2(x*INV_LN2) for SFU-friendly evaluation
#define INV_LN2         1.4426950408889634

// Half of standard gravity (m/s^2 / 2) - used in `pos = v0*t + 0.5*g*t^2`
#define HALF_GRAVITY    4.905

#define VRCHAT_MIRROR_NONE    0
#define VRCHAT_MIRROR_VR      1
#define VRCHAT_MIRROR_DESKTOP 2

#define ATLAS_TEXTURE_SIZE      4096.0

#define TEXT_COUNT              32
#define TEXT_GLYPH_SCALE        0.1
#define TEXTURE_DATA_EPSILON    0.5
#define CM_TO_METER_SCALE       0.01
// Repeater copy count cap. Mirrors MeshBaker.RepeaterRange.
// TEXCOORD3.x is baked as (repeater_idx + 0.5) / TEXT_REPEATER_RANGE so the shader
// can decode without re-deriving R from the layer uniform.
#define TEXT_REPEATER_RANGE       16.0

// Per-vertex line / word index ranges. Mirrors MeshBaker.LineIdxRange / WordIdxRange.
// NORMAL.xy bakes (line_idx + 0.5) / TEXT_LINE_IDX_RANGE and
// (word_idx + 0.5) / TEXT_WORD_IDX_RANGE; the +0.001 in the decode rounds to int.
#define TEXT_LINE_IDX_RANGE       256.0
#define TEXT_WORD_IDX_RANGE       256.0

#define PIVOT_SCALE_TEXT        TEXT_GLYPH_SCALE
#define PIVOT_SCALE_IMAGE       0.1

#define MARGIN_BASE_TEXT        (TEXT_GLYPH_SCALE * 0.5)
#define MARGIN_BASE_IMAGE       (PIVOT_SCALE_IMAGE * 0.5)

// Image quad half-extent in local space (10cm wide quad before scale/transform)
#define IMAGE_QUAD_HALF         0.05

// Effect amplitude scale factors (em-space → world, applied per-effect)
#define EFFECT_AMP_SHAKE        0.02
#define EFFECT_AMP_SCATTER      0.1

// _OutlineWidth slider 0..1 maps to 0..OUTLINE_WIDTH_SCALE SDF units. Anything beyond ~0.85
// SDF (≈ slider 1.7 with the legacy *0.5) hits MTSDF saturation and produces a ragged edge,
// so we cap the slider at the practical limit.
#define OUTLINE_WIDTH_SCALE     0.85

// Screen space layers occupy [1 - SCREEN_SPACE_DEPTH_MAX, 1] in reversed-Z.
// World space content is squeezed into [0, 1 - WORLD_SPACE_DEPTH_MIN - DEPTH_SEAM_GAP].
// DEPTH_SEAM_GAP keeps an Z-fight-free buffer between the two ranges.
#define SCREEN_SPACE_DEPTH_MAX  0.05
#define WORLD_SPACE_DEPTH_MIN   0.05
#define DEPTH_SEAM_GAP          0.001

#define TYPEWRITER_DIR_LTR          0
#define TYPEWRITER_DIR_RTL          1
#define TYPEWRITER_DIR_CENTER_OUT   2

// Group By: which unit advances per progress step (analogous to Shake group_by).
#define TYPEWRITER_GROUP_CHAR   0
#define TYPEWRITER_GROUP_WORD   1
#define TYPEWRITER_GROUP_LINE   2

#define NOISE_MODE_SIMPLEX    0
#define NOISE_MODE_FLOW       1
#define NOISE_MODE_FBM        2
#define NOISE_MODE_TURBULENCE 3
#define NOISE_MODE_RIDGED     4
#define NOISE_MODE_MARBLE     5

// packed_info bit layout (VS→FS):
//   bit 0:    outline_mode
//   bit 1:    world_space
//   bits 2-4: noise_mode
//   bits 5-7: blend_mode
//   bits 8-31: reserved
#define PACK_OUTLINE_MODE(x)    ((x) & 0x1u)
#define PACK_WORLD_SPACE(x)     (((x) & 0x1u) << 1)
#define PACK_NOISE_MODE(x)      (((x) & 0x7u) << 2)
#define PACK_BLEND_MODE(x)      (((x) & 0x7u) << 5)

#define UNPACK_OUTLINE_MODE(p)  ((p) & 0x1u)
#define UNPACK_WORLD_SPACE(p)   (((p) >> 1) & 0x1u)
#define UNPACK_NOISE_MODE(p)    (((p) >> 2) & 0x7u)
#define UNPACK_BLEND_MODE(p)    (((p) >> 5) & 0x7u)

// SM5.0 provides 16 TEXCOORD slots; text_v2f currently uses TEXCOORD0-5 (10 free).
//   TEXCOORD0: glyph_uv (float2, interpolated)
//   TEXCOORD1: char_packed   (uint3 — packed_info, color.rg, color.ba)
//   TEXCOORD2: outline_packed (uint3 — width/round, color.rg, color.ba)
//   TEXCOORD3: noise_packed   (uint4 — params + color)
//   TEXCOORD4: anim_packed    (uint — pack_f16x2(opacity, _))
//   TEXCOORD5: grabPos        (float4 GrabPass UV for blend modes)
// Compression: pack_f16x2 (2 floats per uint), effect params + color combined,
// 4 bit-fields packed into 8 bits inside packed_info.

#endif // TYPOGRAPHY_CONSTANTS_INCLUDED

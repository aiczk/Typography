#ifndef TYPOGRAPHY_CONSTANTS_INCLUDED
#define TYPOGRAPHY_CONSTANTS_INCLUDED

#define EPSILON         1e-6
// Looser epsilon for cull tests where world-coord precision matters
// (1e-6 in world space is below f32 precision at ~1000 unit distance).
#define CULL_EPSILON    1e-4
#define DEG2_RAD        0.017453292519943295
#define HALF_PI         1.5707963267948966
#define PI              3.14159265358979
#define TWO_PI          6.283185307179586

// Half of standard gravity (m/s^2 / 2) - used in `pos = v0*t + 0.5*g*t^2`

#define VR_SCREEN_ASPECT    (16.0 / 9.0)
#define VR_REFERENCE_IPD    0.063
// tan(30°): 60°-tall fixed virtual screen = desktop default-FOV framing 1:1. _CameraFOV is the single zoom knob.
#define VR_SCREEN_HALF_TAN  0.5773503


#define TEXT_GLYPH_SCALE        0.1
#define CM_TO_METER_SCALE       0.01
// Per-vertex line / word index ranges. Mirrors MeshBaker.LineIdxRange / WordIdxRange.
// NORMAL.xy bakes (line_idx + 0.5) / TEXT_LINE_IDX_RANGE and
// (word_idx + 0.5) / TEXT_WORD_IDX_RANGE; the +0.001 in the decode rounds to int.
#define TEXT_LINE_IDX_RANGE       256.0
#define TEXT_WORD_IDX_RANGE       256.0

#define PIVOT_SCALE_TEXT        TEXT_GLYPH_SCALE
#define PIVOT_SCALE_IMAGE       0.1

// Image quad half-extent in local space (10cm wide quad before scale/transform)
#define IMAGE_QUAD_HALF         0.05

// Effect amplitude scale factors (em-space → world, applied per-effect)
#define EFFECT_AMP_SHAKE        0.02
#define EFFECT_AMP_SCATTER      0.1

// _OutlineWidth slider 0..1 maps to 0..OUTLINE_WIDTH_SCALE SDF units. Anything beyond ~0.85
// SDF (≈ slider 1.7 with the legacy *0.5) hits MTSDF saturation and produces a ragged edge,
// so we cap the slider at the practical limit.
#define OUTLINE_WIDTH_SCALE     0.85
// Preserve the pre-aemrange Outline slider: 0.85 centered SDF units at the
// former 0.15em range, with the legacy half-width conversion.
#define OUTLINE_WIDTH_EM_MAX    (OUTLINE_WIDTH_SCALE * 0.5 * 0.15)
#define SHADOW_SOFTNESS_EM_MAX  0.15
#define SHATTER_STAGGER_MAX     0.5

// Screen space layers occupy [1 - SCREEN_SPACE_DEPTH_MAX, 1] in reversed-Z.
// World space content is squeezed into [0, 1 - WORLD_SPACE_DEPTH_MIN - DEPTH_SEAM_GAP].
// DEPTH_SEAM_GAP keeps an Z-fight-free buffer between the two ranges.
#define SCREEN_SPACE_DEPTH_MAX  0.05
#define WORLD_SPACE_DEPTH_MIN   0.05
#define DEPTH_SEAM_GAP          0.001

#define TYPEWRITER_DIR_FORWARD      0
#define TYPEWRITER_DIR_BACKWARD     1
#define TYPEWRITER_DIR_CENTER_OUT   2
#define TYPEWRITER_DIR_CENTER_IN    3
#define TYPEWRITER_DIR_RANDOM       4

#define TYPEWRITER_MODE_SEQUENTIAL  0
#define TYPEWRITER_MODE_WINDOW      1

// Shared text group selectors.
#define TEXT_GROUP_CHARACTER  0
#define TEXT_GROUP_WORD       1
#define TEXT_GROUP_LINE       2
#define TEXT_GROUP_TEXT       3

#define TEXT_ALIGNMENT_CENTER  0
#define TEXT_ALIGNMENT_LEFT    1
#define TEXT_ALIGNMENT_RIGHT   2

#define SCATTER_DIR_RANDOM  0
#define SCATTER_DIR_UP      1
#define SCATTER_DIR_DOWN    2
#define SCATTER_DIR_LEFT    3
#define SCATTER_DIR_RIGHT   4

#define REPEATER_STYLE_SOLID    0
#define REPEATER_STYLE_OUTLINE  1

#define OUTLINE_MODE_OUTLINE  0
#define OUTLINE_MODE_STROKE   1

#define TEXT_BLEND_NORMAL    0
#define TEXT_BLEND_MULTIPLY  1
#define TEXT_BLEND_SCREEN    2
#define TEXT_BLEND_OVERLAY   3
#define TEXT_BLEND_ADD       4
#define TEXT_BLEND_INVERT    5

#define PARTICLE_ANIMATION_EXPLOSIVE      0
#define PARTICLE_ANIMATION_DIRECTION_AXIS 1
#define PARTICLE_ANIMATION_CONE_AXIS      2
#define PARTICLE_ANIMATION_VISCOUSE       3
#define PARTICLE_ANIMATION_TWIRL          4
#define PARTICLE_ANIMATION_TWIRLY         5
#define PARTICLE_ANIMATION_VORTEX         6
#define PARTICLE_ANIMATION_FIRE           7
#define PARTICLE_ANIMATION_JET_SIDEWAYS   8
#define PARTICLE_ANIMATION_FRACTAL_OMNI   9
#define PARTICLE_ANIMATION_FRACTAL_UNI   10

#define NOISE_MODE_SIMPLEX    0
#define NOISE_MODE_FLOW       1
#define NOISE_MODE_FBM        2
#define NOISE_MODE_TURBULENCE 3
#define NOISE_MODE_RIDGED     4
#define NOISE_MODE_MARBLE     5

// packed_info bit layout (VS→FS):
//   bit 0:    outline_mode
//   bits 1-3: noise_mode
//   bits 4-6: blend_mode
//   bits 7-9: noise_octaves
//   bits 10-25: opacity_mult (Float16)
//   bits 26-31: reserved
#define PACK_OUTLINE_MODE(x)    ((x) & 0x1u)
#define PACK_NOISE_MODE(x)      (((x) & 0x7u) << 1)
#define PACK_BLEND_MODE(x)      (((x) & 0x7u) << 4)
#define PACK_NOISE_OCTAVES(x)   (((uint)(x) & 0x7u) << 7)
#define PACK_OPACITY(x)         ((f32tof16(x) & 0xFFFFu) << 10)

#define UNPACK_OUTLINE_MODE(p)  ((p) & 0x1u)
#define UNPACK_NOISE_MODE(p)    (((p) >> 1) & 0x7u)
#define UNPACK_BLEND_MODE(p)    (((p) >> 4) & 0x7u)
#define UNPACK_NOISE_OCTAVES(p) (((p) >> 7) & 0x7u)
#define UNPACK_OPACITY(p)       f16tof32(((p) >> 10) & 0xFFFFu)

// SM5.0 provides 16 TEXCOORD slots; text_v2f currently uses TEXCOORD0-5 (10 free).
//   TEXCOORD0: glyph_uv (float2, interpolated)
//   TEXCOORD1: char_packed   (uint4 — packed_info, color.rg, color.ba, atlas_min)
//   TEXCOORD2: outline_packed (uint4 — width/round, color.rg, color.ba, atlas_max)
//   TEXCOORD3: noise_packed   (uint4 — params + color; .w upper 16 bits free)
//   TEXCOORD4: shadow_packed  (uint4 - offset, softness/intensity, color)
//   TEXCOORD5: grabPos        (float4 GrabPass UV for blend modes)
// Compression: pack_f16x2 (2 floats per uint), effect params + color combined,
// discrete fields and Float16 opacity packed inside packed_info.

#endif // TYPOGRAPHY_CONSTANTS_INCLUDED

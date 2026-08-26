#ifndef TYPOGRAPHY_EFFECTS_INCLUDED
#define TYPOGRAPHY_EFFECTS_INCLUDED

// Typewriter and Scatter resolve their own rotation pivot
// from group_by (glyph / word / line center). Rotate the corner and center with
// one shared matrix so subsequent per-glyph scaling keeps the same pivot.

inline void apply_pivot_rotation_xyz_pair(
    inout float3 corner,
    inout float3 center,
    float3 pivot,
    float3 rotation_xyz)
{
    [branch] if (dot(rotation_xyz, rotation_xyz) > EPSILON)
    {
        float3x3 rotation = rotation_matrix(rotation_xyz);
        corner = pivot + mul(rotation, corner - pivot);
        center = pivot + mul(rotation, center - pivot);
    }
}

inline void apply_pivot_rotation_z(
    inout float3 corner,
    float3 pivot,
    float angle_z)
{
    [branch] if (abs(angle_z) > EPSILON)
        corner.xy = pivot.xy + rotate2d(corner.xy - pivot.xy, angle_z);
}

// `unit_pos` and `unit_count` are the index/total in the chosen group:
//   GROUP_CHAR → char_pos / char_count
//   GROUP_WORD → word_idx / word_count
//   GROUP_LINE → line_idx / line_count
// All glyphs sharing a unit (e.g. same word) reveal together.
inline float calculate_typewriter_anim(
    int unit_pos,
    uint unit_count,
    int mode,
    float progress,
    float smooth_width)
{
    float total_range = (float)unit_count + smooth_width;
    float extended_progress = total_range * saturate(progress);
    float fade_start = extended_progress - smooth_width;

    float effective_pos;
    if (mode == TYPEWRITER_DIR_LTR)
        effective_pos = (float)unit_pos;
    else if (mode == TYPEWRITER_DIR_RTL)
        effective_pos = (float)(unit_count - 1 - unit_pos);
    else // TYPEWRITER_DIR_CENTER_OUT
    {
        float center = (float)(unit_count - 1) * 0.5;
        effective_pos = abs((float)unit_pos - center) * 2.0;
    }

    // Instant typewriter: hard step matching the smooth path's visibility boundary.
    if (smooth_width <= EPSILON)
        return (effective_pos < fade_start) ? 0.0 : 1.0;

    float t = (effective_pos - fade_start) / smooth_width;
    float visibility = 1.0 - saturate(t);
    visibility = ease_smooth(visibility);
    return 1.0 - visibility;
}

struct TypewriterResult
{
    bool is_visible;
    float in_factor;   // 0 visible → 1 hidden during In phase
    float out_factor;  // 0 visible → 1 hidden during Out phase
};

#define TYPEWRITER_MODE_SEQUENTIAL  0
#define TYPEWRITER_MODE_WINDOW      1

// Compute the anchor offset (em) for a line of given width under the active anchor mode.
// anchor_mode: 0=Center, 1=Left, 2=Right. Spacing-aware: width is the spacing-multiplied runtime value.
inline float compute_anchor_offset_em(float line_width_em, float spacing_mul, int anchor_mode)
{
    float runtime_width = line_width_em * spacing_mul;
    return (anchor_mode == 1) ? -line_width_em * 0.5
         : (anchor_mode == 2) ?  line_width_em * 0.5 - runtime_width
                              : -runtime_width * 0.5;
}

// True visible-range center in UNIT space. Window RTL/CENTER_OUT can split the
// visible units into disjoint ranges, so those modes use a length-weighted centroid.
// center_smooth: 0 = snap per unit (boundaries stepped), 1 = continuous lerp.
inline void accumulate_typewriter_center_range(
    float lo, float hi, float domain_hi,
    inout float weight, inout float moment)
{
    lo = clamp(lo, 0.0, domain_hi);
    hi = clamp(hi, 0.0, domain_hi);
    float range = max(hi - lo, 0.0);
    weight += range;
    moment += range * (lo + hi) * 0.5;
}

inline float compute_window_typewriter_visible_center(
    uint unit_count, int direction,
    float window_base, float visible_count, float animating_count,
    float in_width, float out_width)
{
    float domain_hi = (float)unit_count;
    float window_start = window_base + visible_count;
    float window_end = window_start + animating_count;
    float display_count = visible_count + animating_count;
    float weight = 0.0;
    float moment = 0.0;

    if (direction == TYPEWRITER_DIR_RTL)
    {
        float out_end = window_end - out_width;
        accumulate_typewriter_center_range(
            window_base, min(window_start, out_end), domain_hi, weight, moment);
        accumulate_typewriter_center_range(
            max(window_start, window_end - in_width), out_end, domain_hi, weight, moment);
    }
    else if (direction == TYPEWRITER_DIR_CENTER_OUT)
    {
        float display_center = window_base + display_count * 0.5;
        float out_left_end = display_center - out_width * 0.5;
        float out_right_start = display_center + out_width * 0.5;
        float animating_center = window_start + animating_count * 0.5;
        float in_left = animating_center - in_width * 0.5;
        float in_right = animating_center + in_width * 0.5;

        accumulate_typewriter_center_range(
            window_base, min(window_start, out_left_end), domain_hi, weight, moment);
        accumulate_typewriter_center_range(
            max(window_base, out_right_start), window_start, domain_hi, weight, moment);
        accumulate_typewriter_center_range(
            in_left, min(in_right, out_left_end), domain_hi, weight, moment);
        accumulate_typewriter_center_range(
            max(in_left, out_right_start), in_right, domain_hi, weight, moment);
    }
    else
    {
        accumulate_typewriter_center_range(
            window_base + out_width,
            window_start + in_width,
            domain_hi, weight, moment);
    }

    return weight > EPSILON ? moment / weight : domain_hi * 0.5;
}

inline float compute_typewriter_visible_center(
    uint unit_count, int mode, int direction,
    float in_progress, float out_progress,
    int window_hide, int window_visible, int window_animating,
    float center_smooth)
{
    if (unit_count == 0) return 0.0;
    in_progress = saturate(in_progress);
    out_progress = saturate(out_progress);
    center_smooth = saturate(center_smooth);

    float lo = 0.0;
    float hi = 0.0;
    if (mode == TYPEWRITER_MODE_WINDOW)
    {
        float window_base = max((float)window_hide, 0.0);
        float visible_count = max((float)window_visible, 0.0);
        float animating_count = max((float)window_animating, 0.0);
        float display_count = visible_count + animating_count;
        float in_width = in_progress * animating_count;
        float out_width = out_progress * display_count;
        float center_cont = compute_window_typewriter_visible_center(
            unit_count, direction,
            window_base, visible_count, animating_count,
            in_width, out_width);
        float center_step = compute_window_typewriter_visible_center(
            unit_count, direction,
            window_base, visible_count, animating_count,
            floor(in_width + 0.5), floor(out_width + 0.5));
        return lerp(center_step, center_cont, center_smooth);
    }
    else if (direction == TYPEWRITER_DIR_RTL)
    {
        lo = (1.0 - in_progress) * (float)unit_count;
        hi = (1.0 - out_progress) * (float)unit_count;
    }
    else if (direction == TYPEWRITER_DIR_CENTER_OUT)
    {
        return (float)unit_count * 0.5;
    }
    else
    {
        lo = out_progress * (float)unit_count;
        hi = in_progress * (float)unit_count;
    }
    hi = max(hi, lo);
    float center_cont = (lo + hi) * 0.5;
    float center_step = (floor(lo + 0.5) + floor(hi + 0.5)) * 0.5;
    return clamp(lerp(center_step, center_cont, center_smooth), 0.0, (float)unit_count);
}

inline TypewriterResult calculate_typewriter_visibility_full(
    int unit_pos,
    uint unit_count,
    int typewriter_mode,
    int typewriter_direction,
    float in_progress,
    float typewriter_smoothness,
    float out_progress,
    int window_hide,
    int window_visible,
    int window_animating)
{
    TypewriterResult result;
    result.in_factor = 0.0;
    result.out_factor = 0.0;
    result.is_visible = true;

    int win_base, win_start, win_size, display_size;
    if (typewriter_mode == TYPEWRITER_MODE_WINDOW)
    {
        win_base = window_hide;
        win_start = window_hide + window_visible;
        win_size = window_animating;
        display_size = window_hide + window_visible + window_animating;
    }
    else
    {
        win_base = 0;
        win_start = 0;
        win_size = (int)unit_count;
        display_size = (int)unit_count;
    }

    if (unit_pos < win_base || unit_pos >= display_size) { result.is_visible = false; return result; }

    // in_progress default = 1 (fully revealed) → calculate_typewriter_anim returns 0.
    // Skip the call to save ~20 ALU per glyph in the common idle state.
    [branch] if (in_progress < 1.0 - EPSILON)
    {
        if (unit_pos >= win_start)
        {
            int local_pos = unit_pos - win_start;
            result.in_factor = calculate_typewriter_anim(
                local_pos, (uint)max(win_size, 1), typewriter_direction,
                in_progress, typewriter_smoothness);
            if (result.in_factor >= 0.999) result.is_visible = false;
        }
    }

    [branch] if (out_progress > EPSILON)
    {
        float out_anim = calculate_typewriter_anim(
            unit_pos - win_base, (uint)max(display_size - win_base, 1), typewriter_direction,
            out_progress, typewriter_smoothness);
        result.out_factor = 1.0 - out_anim;
        if (result.out_factor >= 1.0 - 0.001) result.is_visible = false;
    }

    return result;
}

struct TypewriterDeform
{
    float3 position_offset;
    float3 rotation;
};

// Caller must gate on in_factor > EPSILON || out_factor > EPSILON.
inline TypewriterDeform calculate_typewriter_deform(
    float in_factor,
    float4 in_position,
    float4 in_rotation,
    float out_factor,
    float4 out_position,
    float4 out_rotation)
{
    TypewriterDeform result;
    float in_eased = ease_out_cubic(in_factor);
    float out_eased = ease_out_cubic(out_factor);

    float3 in_rot = (dot(in_rotation.xyz, in_rotation.xyz) > EPSILON)
        ? in_rotation.xyz * DEG2_RAD * in_eased : float3(0, 0, 0);
    float3 out_rot = (dot(out_rotation.xyz, out_rotation.xyz) > EPSILON)
        ? out_rotation.xyz * DEG2_RAD * out_eased : float3(0, 0, 0);
    result.rotation = in_rot + out_rot;
    result.position_offset = (in_position.xyz * in_eased + out_position.xyz * out_eased) * TEXT_GLYPH_SCALE;
    return result;
}

// `hash_key` is the group_by-resolved seed (char_pos / word_idx / line_idx).
// simplex2d traverses time on the y-axis for C² continuity (smooth at any frequency);
// hash_key * 7.13 spaces seeds across simplex lattice cells to decorrelate adjacent chars.
inline float2 calculate_shake_deform(
    int hash_key,
    float time,
    float shake_intensity,
    float shake_frequency)
{
    float seed = float(hash_key) * 7.13;
    float t = time * shake_frequency;
    float2 offset = float2(
        simplex2d(float2(seed, t)),
        simplex2d(float2(seed + 311.7, t))
    );
    return offset * shake_intensity * EFFECT_AMP_SHAKE;
}


#define SCATTER_DIR_RANDOM  0
#define SCATTER_DIR_UP      1
#define SCATTER_DIR_DOWN    2
#define SCATTER_DIR_LEFT    3
#define SCATTER_DIR_RIGHT   4

struct ScatterResult
{
    float3 offset;      // Position offset (xyz)
    float3 rotation;    // Rotation in radians (xyz)
    float3 scale;       // Scale multiplier (xyz)
    float opacity;      // Opacity multiplier
};

// Caller must gate on progress > EPSILON (the Text VS does so via [branch]).
// hash_key resolves group_by upstream: char_pos / word_idx / line_idx + Repeater
// salt. Chars sharing a key receive identical scatter output (group cohesion).
inline ScatterResult calculate_scatter(
    int hash_key,
    int direction,
    float progress,
    float target_fade,
    float3 max_distance,
    float3 max_rotation,
    float3 target_scale)
{
    ScatterResult result;
    progress = saturate(progress);

    // Deterministic random values keyed by hash_key.
    float2 char_hash = hash22(float2(hash_key * 7.31, hash_key * 13.17));
    float3 char_hash3 = hash31(hash_key * 17.53);
    float angle_hash = char_hash.x;

    float2 scatter_dir;
    switch (direction)
    {
        case SCATTER_DIR_RANDOM:
            float angle = angle_hash * TWO_PI;
            scatter_dir = float2(cos(angle), sin(angle));
            break;

        case SCATTER_DIR_UP:
            scatter_dir = float2(angle_hash * 0.4 - 0.2, 1.0);
            break;

        case SCATTER_DIR_DOWN:
            scatter_dir = float2(angle_hash * 0.4 - 0.2, -1.0);
            break;

        case SCATTER_DIR_LEFT:
            scatter_dir = float2(-1.0, angle_hash * 0.4 - 0.2);
            break;

        case SCATTER_DIR_RIGHT:
            scatter_dir = float2(1.0, angle_hash * 0.4 - 0.2);
            break;

        default:
            scatter_dir = float2(0, 0);
            break;
    }

    // Distance: apply per-key variation (50%-100% of max)
    float3 dist_variation = 0.5 + char_hash3 * 0.5;
    float2 normalized_dir = length(scatter_dir) > EPSILON ? normalize(scatter_dir) : float2(0, 0);
    result.offset.xy = normalized_dir * max_distance.xy * dist_variation.xy * progress * EFFECT_AMP_SCATTER;
    result.offset.z = (char_hash3.z - 0.5) * max_distance.z * progress * EFFECT_AMP_SCATTER;

    // Rotation: random direction per axis (sign(0)=0 would freeze an axis, so
    // use a step-then-remap to guarantee {-1, +1}).
    float3 rot_dir = (step(0.5, char_hash3) * 2.0) - 1.0;
    result.rotation = radians(max_rotation) * progress * rot_dir * dist_variation;

    result.scale = lerp(float3(1, 1, 1), target_scale, progress);

    // Opacity: Fade=0 keeps visible, Fade=1 becomes invisible at full progress
    result.opacity = 1.0 - target_fade * progress;

    return result;
}

struct MTSDFSample
{
    half sd;            // Signed distance from MSDF median (sharp corners)
    half sd_rounded;    // Signed distance from SDF alpha (rounded corners)
    half opacity;       // Main text opacity
};

// _PxRange and _FontTextureSize are baked uniforms from msdf-atlas-gen.
inline float compute_screen_px_range(float2 glyph_uv)
{
    float2 dx = ddx(glyph_uv);
    float2 dy = ddy(glyph_uv);
    float uv_area = abs(dx.x * dy.y - dx.y * dy.x);
    float texel_diam = sqrt(max(uv_area, 1e-12)) * _FontTextureSize;
    return max(_PxRange / texel_diam, 1.0);
}

inline MTSDFSample sample_mtsdf(float2 glyph_uv, half screen_px_range)
{
    MTSDFSample result;
    half4 mtsdf = _FontTexture.Sample(sampler_LinearClamp, glyph_uv);
    half med = median(mtsdf.rgb);
    result.sd = mad((half)2.0, med, (half)-1.0);
    result.sd_rounded = mad((half)2.0, mtsdf.a, (half)-1.0);
    result.opacity = saturate(result.sd * screen_px_range + (half)0.5);
    return result;
}

void apply_outline_effect(
    inout half3 accum_color,
    inout half accum_alpha,
    half sd_sharp,
    half sd_rounded,
    half screen_px_range,
    half opacity_mult,
    half outline_width,
    half outline_round,
    half4 outline_color,
    uint outline_mode)
{
    half sd_inner = sd_sharp;
    half sd_outer = lerp(sd_sharp, sd_rounded, outline_round);

    half outer_opacity = saturate((sd_outer + outline_width) * screen_px_range + (half)0.5);
    half inner_opacity = saturate(sd_inner * screen_px_range + (half)0.5);
    // saturate prevents negative ring opacity at AA edges (Stroke mode where outer < inner)
    half outline_opacity = saturate(outer_opacity - inner_opacity * (half)outline_mode);

    half outline_alpha = outline_opacity * outline_color.a * opacity_mult;

    accum_color = outline_color.rgb * outline_alpha + accum_color * ((half)1.0 - outline_alpha);
    accum_alpha = outline_alpha + accum_alpha * ((half)1.0 - outline_alpha);
}

void apply_main_text(
    inout half3 accum_color,
    inout half accum_alpha,
    half main_opacity,
    half opacity_mult,
    half4 text_color)
{
    half main_alpha = main_opacity * text_color.a * opacity_mult;
    accum_color = text_color.rgb * main_alpha + accum_color * ((half)1.0 - main_alpha);
    accum_alpha = main_alpha + accum_alpha * ((half)1.0 - main_alpha);
}

// Caller must gate on intensity > EPSILON (the Text FS does so via [branch]).
// Still bail early if the underlying glyph is fully transparent — nothing to
// colour and we'd waste an octave noise eval per pixel.
void apply_noise_effect(
    inout half3 accum_color,
    half accum_alpha,
    half main_opacity,
    float2 glyph_uv,
    float char_offset,
    float time,
    uint mode,
    int octaves,
    float intensity,
    float scale,
    float speed,
    half3 effect_color)
{
    if (main_opacity <= EPSILON)
        return;

    float2 uv = (glyph_uv + char_offset) * scale;
    float anim_time = time * speed;

    float noise_value = 0.0;

    [branch]
    switch (mode)
    {
        case NOISE_MODE_SIMPLEX:
            noise_value = simplex3d(float3(uv, anim_time)) * 0.5 + 0.5;
            break;
        case NOISE_MODE_FLOW:
            noise_value = flow_noise_animated(uv, anim_time);
            break;
        case NOISE_MODE_FBM:
            noise_value = fbm_animated(uv, anim_time, octaves) * 0.5 + 0.5;
            break;
        case NOISE_MODE_TURBULENCE:
            noise_value = turbulence_animated(uv, anim_time, octaves);
            break;
        case NOISE_MODE_RIDGED:
            noise_value = ridged_animated(uv, anim_time, octaves);
            break;
        case NOISE_MODE_MARBLE:
            noise_value = marble_animated(uv, anim_time, octaves, 2.0);
            break;
        default:
            return;
    }

    half blend_factor = saturate((half)noise_value * (half)intensity);
    half effect_mask = saturate(main_opacity * (half)2.0);
    // accum_color is premultiplied. Keep the replacement colour in the same
    // representation or translucent glyph edges become over-bright (RGB > A).
    accum_color = lerp(accum_color, effect_color * accum_alpha, blend_factor * effect_mask);
}

struct EffectParams
{
    half4 text_color;       // rgba=text_color
    half4 outline;
    half4 outline_color;    // rgba=color
};

void apply_effects(
    inout half3 accum_color,
    inout half accum_alpha,
    out MTSDFSample msdf_out,
    float2 glyph_uv,            // direct atlas UV
    half opacity_mult,
    EffectParams params,
    uint packed_info)
{
    uint outline_mode = UNPACK_OUTLINE_MODE(packed_info);

    half screen_px_range = (half)compute_screen_px_range(glyph_uv);
    MTSDFSample msdf = sample_mtsdf(glyph_uv, screen_px_range);

    half outline_masked_opacity = opacity_mult * params.text_color.a;

    [branch] if (params.outline.x > EPSILON)
    {
        apply_outline_effect(accum_color, accum_alpha,
            msdf.sd, msdf.sd_rounded, screen_px_range, outline_masked_opacity,
            params.outline.x, params.outline.y,
            params.outline_color, outline_mode);
    }

    // Stroke mode: skip main text fill
    half fill_mask = (half)1.0 - (half)outline_mode;

    apply_main_text(accum_color, accum_alpha,
        msdf.opacity, opacity_mult * fill_mask, params.text_color);

    msdf_out = msdf;
}

#endif // TYPOGRAPHY_EFFECTS_INCLUDED

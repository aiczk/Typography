#ifndef TYPOGRAPHY_EFFECTS_INCLUDED
#define TYPOGRAPHY_EFFECTS_INCLUDED

// Typewriter and Scatter resolve their own transform pivots. Transform the
// corner and glyph center together so later effects retain the intended origin.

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

inline void apply_pivot_scale_pair(
    inout float3 corner,
    inout float3 center,
    float3 pivot,
    float3 scale)
{
    [branch] if (any(abs(scale - 1.0) > EPSILON))
    {
        corner = pivot + (corner - pivot) * scale;
        center = pivot + (center - pivot) * scale;
    }
}

// `unit_pos` and `unit_count` are the index/total in the chosen group:
//   GROUP_CHAR → char_pos / char_count
//   GROUP_WORD → word_idx / word_count
//   GROUP_LINE → line_idx / line_count
// All glyphs sharing a unit (e.g. same word) reveal together.
inline float calculate_typewriter_anim(
    int unit_pos,
    uint unit_count,
    int direction,
    int random_salt,
    float progress,
    float smooth_width)
{
    float total_range = (float)unit_count + smooth_width;
    float extended_progress = total_range * saturate(progress);
    float fade_start = extended_progress - smooth_width;

    float effective_pos;
    if (direction == TYPEWRITER_DIR_FORWARD)
        effective_pos = (float)unit_pos;
    else if (direction == TYPEWRITER_DIR_BACKWARD)
        effective_pos = (float)(unit_count - 1 - unit_pos);
    else if (direction == TYPEWRITER_DIR_CENTER_OUT)
    {
        float center = (float)(unit_count - 1) * 0.5;
        effective_pos = abs((float)unit_pos - center) * 2.0;
    }
    else if (direction == TYPEWRITER_DIR_CENTER_IN)
    {
        effective_pos = (float)min(unit_pos, (int)unit_count - 1 - unit_pos) * 2.0;
    }
    else // TYPEWRITER_DIR_RANDOM
    {
        uint key = (uint)unit_pos ^ ((uint)random_salt * 0x9E3779B9u);
        effective_pos = (float)(pcg_hash(key) >> 8u) * (1.0 / 16777216.0) * (float)unit_count;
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

// Position a naturally-spaced line inside the widest line's horizontal extent.
// alignment: 0=Center, 1=Left, 2=Right.
inline float compute_line_alignment_offset_em(
    float line_width_em,
    float max_line_width_em,
    int alignment)
{
    return (alignment == TEXT_ALIGNMENT_LEFT) ? -max_line_width_em * 0.5
         : (alignment == TEXT_ALIGNMENT_RIGHT) ? max_line_width_em * 0.5 - line_width_em
                                               : -line_width_em * 0.5;
}

// Keep the selected point fixed while runtime spacing changes the line width.
// anchor_mode: 0=Center, 1=Left, 2=Right.
inline float compute_spacing_anchor_delta_em(
    float line_width_em,
    float spacing_mul,
    int anchor_mode)
{
    float width_delta = line_width_em * (spacing_mul - 1.0);
    return (anchor_mode == TEXT_ALIGNMENT_LEFT) ? 0.0
         : (anchor_mode == TEXT_ALIGNMENT_RIGHT) ? -width_delta
                                                 : -width_delta * 0.5;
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

inline void accumulate_typewriter_center_range_clipped(
    float lo, float hi, float domain_hi,
    float clip_lo, float clip_hi,
    inout float weight, inout float moment)
{
    lo = max(lo, clip_lo);
    hi = min(hi, clip_hi);
    accumulate_typewriter_center_range(lo, hi, domain_hi, weight, moment);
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

    if (direction == TYPEWRITER_DIR_BACKWARD)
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
    else if (direction == TYPEWRITER_DIR_CENTER_IN)
    {
        float in_half = in_width * 0.5;
        float out_left = window_base + out_width * 0.5;
        float out_right = window_end - out_width * 0.5;

        accumulate_typewriter_center_range(
            max(window_base, out_left), min(window_start + in_half, out_right),
            domain_hi, weight, moment);
        accumulate_typewriter_center_range(
            max(window_end - in_half, out_left), min(window_end, out_right),
            domain_hi, weight, moment);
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

// Visible-range center clipped to one source line. The result remains in the
// global unit domain; callers subtract range_start to obtain a line-local center.
inline float compute_window_typewriter_visible_center_in_range(
    uint unit_count, int direction,
    float window_base, float visible_count, float animating_count,
    float in_width, float out_width,
    float range_start, float range_count,
    out float visible_weight)
{
    float domain_hi = (float)unit_count;
    float clip_lo = clamp(range_start, 0.0, domain_hi);
    float clip_hi = clamp(range_start + range_count, clip_lo, domain_hi);
    float window_start = window_base + visible_count;
    float window_end = window_start + animating_count;
    float display_count = visible_count + animating_count;
    float weight = 0.0;
    float moment = 0.0;

    if (direction == TYPEWRITER_DIR_BACKWARD)
    {
        float out_end = window_end - out_width;
        accumulate_typewriter_center_range_clipped(
            window_base, min(window_start, out_end), domain_hi,
            clip_lo, clip_hi, weight, moment);
        accumulate_typewriter_center_range_clipped(
            max(window_start, window_end - in_width), out_end, domain_hi,
            clip_lo, clip_hi, weight, moment);
    }
    else if (direction == TYPEWRITER_DIR_CENTER_OUT)
    {
        float display_center = window_base + display_count * 0.5;
        float out_left_end = display_center - out_width * 0.5;
        float out_right_start = display_center + out_width * 0.5;
        float animating_center = window_start + animating_count * 0.5;
        float in_left = animating_center - in_width * 0.5;
        float in_right = animating_center + in_width * 0.5;

        accumulate_typewriter_center_range_clipped(
            window_base, min(window_start, out_left_end), domain_hi,
            clip_lo, clip_hi, weight, moment);
        accumulate_typewriter_center_range_clipped(
            max(window_base, out_right_start), window_start, domain_hi,
            clip_lo, clip_hi, weight, moment);
        accumulate_typewriter_center_range_clipped(
            in_left, min(in_right, out_left_end), domain_hi,
            clip_lo, clip_hi, weight, moment);
        accumulate_typewriter_center_range_clipped(
            max(in_left, out_right_start), in_right, domain_hi,
            clip_lo, clip_hi, weight, moment);
    }
    else if (direction == TYPEWRITER_DIR_CENTER_IN)
    {
        float in_half = in_width * 0.5;
        float out_left = window_base + out_width * 0.5;
        float out_right = window_end - out_width * 0.5;

        accumulate_typewriter_center_range_clipped(
            max(window_base, out_left), min(window_start + in_half, out_right),
            domain_hi, clip_lo, clip_hi, weight, moment);
        accumulate_typewriter_center_range_clipped(
            max(window_end - in_half, out_left), min(window_end, out_right),
            domain_hi, clip_lo, clip_hi, weight, moment);
    }
    else
    {
        accumulate_typewriter_center_range_clipped(
            window_base + out_width,
            window_start + in_width,
            domain_hi, clip_lo, clip_hi, weight, moment);
    }

    visible_weight = weight;
    return weight > EPSILON ? moment / weight : (clip_lo + clip_hi) * 0.5;
}

inline float compute_typewriter_visible_center_in_range(
    uint unit_count, int mode, int direction,
    float in_progress, float out_progress,
    int window_hide, int window_visible, int window_animating,
    float center_smooth,
    float range_start, uint range_count)
{
    if (unit_count == 0 || range_count == 0) return range_start;
    if (direction == TYPEWRITER_DIR_RANDOM)
        return range_start + (float)range_count * 0.5;

    in_progress = saturate(in_progress);
    out_progress = saturate(out_progress);
    center_smooth = saturate(center_smooth);

    float window_base;
    float visible_count;
    float animating_count;
    if (mode == TYPEWRITER_MODE_WINDOW)
    {
        window_base = max((float)window_hide, 0.0);
        visible_count = max((float)window_visible, 0.0);
        animating_count = max((float)window_animating, 0.0);
    }
    else
    {
        window_base = 0.0;
        visible_count = 0.0;
        animating_count = (float)unit_count;
    }

    float display_count = visible_count + animating_count;
    float in_width = in_progress * animating_count;
    float out_width = out_progress * display_count;
    float continuous_weight;
    float center_cont = compute_window_typewriter_visible_center_in_range(
        unit_count, direction,
        window_base, visible_count, animating_count,
        in_width, out_width,
        range_start, (float)range_count,
        continuous_weight);
    float stepped_weight;
    float center_step = compute_window_typewriter_visible_center_in_range(
        unit_count, direction,
        window_base, visible_count, animating_count,
        floor(in_width + 0.5), floor(out_width + 0.5),
        range_start, (float)range_count,
        stepped_weight);
    if (stepped_weight <= EPSILON && continuous_weight > EPSILON)
        center_step = clamp(floor(center_cont) + 0.5, range_start, range_start + (float)range_count);
    return lerp(center_step, center_cont, center_smooth);
}

inline float compute_typewriter_visible_center(
    uint unit_count, int mode, int direction,
    float in_progress, float out_progress,
    int window_hide, int window_visible, int window_animating,
    float center_smooth)
{
    if (unit_count == 0) return 0.0;
    if (direction == TYPEWRITER_DIR_RANDOM)
        return (float)unit_count * 0.5;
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
    else if (direction == TYPEWRITER_DIR_BACKWARD)
    {
        lo = (1.0 - in_progress) * (float)unit_count;
        hi = (1.0 - out_progress) * (float)unit_count;
    }
    else if (direction == TYPEWRITER_DIR_CENTER_OUT || direction == TYPEWRITER_DIR_CENTER_IN)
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
    int typewriter_random_salt,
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
                typewriter_random_salt, in_progress, typewriter_smoothness);
            if (result.in_factor >= 0.999) result.is_visible = false;
        }
    }

    [branch] if (out_progress > EPSILON)
    {
        float out_anim = calculate_typewriter_anim(
            unit_pos - win_base, (uint)max(display_size - win_base, 1), typewriter_direction,
            typewriter_random_salt, out_progress, typewriter_smoothness);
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
    float sd;            // Signed distance in em from MSDF median (sharp corners)
    float sd_rounded;    // Signed distance in em from true SDF alpha (rounded corners)
    float opacity;       // Main text opacity
};

// _MTSDFParams is baked from msdf-atlas-gen's atlas JSON:
// x=range/emSize, y=rangeMiddle/emSize, z=emSize/textureWidth,
// w=range/textureWidth.
inline float decode_mtsdf_distance_em(float encoded_distance)
{
    return (encoded_distance - 0.5) * _MTSDFParams.x + _MTSDFParams.y;
}

inline float compute_screen_px_range(float2 glyph_uv)
{
    float2 dx = ddx(glyph_uv);
    float2 dy = ddy(glyph_uv);
    float2 screen_tex_size = rsqrt(max(dx * dx + dy * dy, 1e-12));
    float2 unit_range = _MTSDFParams.ww;
    return max(0.5 * dot(unit_range, screen_tex_size), 1.0);
}

inline float compute_aa_width_em(float screen_px_range)
{
    return _MTSDFParams.x / screen_px_range;
}

inline MTSDFSample sample_mtsdf(float2 glyph_uv, float aa_width_em)
{
    MTSDFSample result;
    float4 mtsdf = _FontTexture.Sample(sampler_LinearClamp, glyph_uv);
    result.sd = decode_mtsdf_distance_em(median(mtsdf.rgb));
    result.sd_rounded = decode_mtsdf_distance_em(mtsdf.a);
    result.opacity = saturate(result.sd / aa_width_em + 0.5);
    return result;
}

inline float atlas_rect_mask(float2 uv, float4 rect)
{
    float2 lower = step(rect.xy, uv);
    float2 upper = step(uv, rect.zw);
    return lower.x * lower.y * upper.x * upper.y;
}

void apply_shadow_effect(
    inout float3 accum_color,
    inout float accum_alpha,
    float2 glyph_uv,
    float4 atlas_rect,
    float aa_width_em,
    float shadow_strength,
    float2 offset_em,
    float softness_em,
    float4 shadow_color)
{
    float2 shadow_uv = glyph_uv - offset_em * _MTSDFParams.z;
    float shadow_bounds = atlas_rect_mask(shadow_uv, atlas_rect);
    float2 safe_shadow_uv = clamp(shadow_uv, atlas_rect.xy, atlas_rect.zw);
    float shadow_distance_em = decode_mtsdf_distance_em(
        _FontTexture.Sample(sampler_LinearClamp, safe_shadow_uv).a);
    float effective_softness_em = max(softness_em, aa_width_em);
    float shadow_opacity = smoothstep(-effective_softness_em, 0.0, shadow_distance_em)
        * shadow_bounds;
    float shadow_alpha = shadow_opacity * shadow_strength;

    accum_color = shadow_color.rgb * shadow_alpha + accum_color * (1.0 - shadow_alpha);
    accum_alpha = shadow_alpha + accum_alpha * (1.0 - shadow_alpha);
}

void apply_outline_effect(
    inout float3 accum_color,
    inout float accum_alpha,
    float sd_sharp,
    float sd_rounded,
    float aa_width_em,
    float opacity_mult,
    float outline_width,
    float outline_round,
    float4 outline_color,
    uint outline_mode)
{
    float sd_inner = sd_sharp;
    float sd_outer = lerp(sd_sharp, sd_rounded, outline_round);
    float outer_opacity = saturate((sd_outer + outline_width) / aa_width_em + 0.5);
    float inner_opacity = saturate(sd_inner / aa_width_em + 0.5);
    // saturate prevents negative ring opacity at AA edges (Stroke mode where outer < inner)
    float outline_opacity = saturate(outer_opacity - inner_opacity * (float)outline_mode);

    float outline_alpha = outline_opacity * outline_color.a * opacity_mult;

    accum_color = outline_color.rgb * outline_alpha + accum_color * (1.0 - outline_alpha);
    accum_alpha = outline_alpha + accum_alpha * (1.0 - outline_alpha);
}

void apply_main_text(
    inout float3 accum_color,
    inout float accum_alpha,
    float main_opacity,
    float opacity_mult,
    float4 text_color)
{
    float main_alpha = main_opacity * text_color.a * opacity_mult;
    accum_color = text_color.rgb * main_alpha + accum_color * (1.0 - main_alpha);
    accum_alpha = main_alpha + accum_alpha * (1.0 - main_alpha);
}

// Caller must gate on intensity > EPSILON (the Text FS does so via [branch]).
// Still bail early if the underlying glyph is fully transparent — nothing to
// colour and we'd waste an octave noise eval per pixel.
void apply_noise_effect(
    inout float3 accum_color,
    float accum_alpha,
    float main_opacity,
    float2 glyph_uv,
    float char_offset,
    float time,
    uint mode,
    int octaves,
    float intensity,
    float scale,
    float speed,
    float3 effect_color)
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

    float blend_factor = saturate(noise_value * intensity);
    float effect_mask = saturate(main_opacity * 2.0);
    // accum_color is premultiplied. Keep the replacement colour in the same
    // representation or translucent glyph edges become over-bright (RGB > A).
    accum_color = lerp(accum_color, effect_color * accum_alpha, blend_factor * effect_mask);
}

struct EffectParams
{
    float4 text_color;       // rgba=text_color
    float4 outline;          // x=width_em, y=roundness
    float4 outline_color;    // rgba=color
    float4 shadow;           // xy=offset_em, z=softness_em, w=intensity
    float4 shadow_color;     // rgba=color
};

void apply_effects(
    inout float3 accum_color,
    inout float accum_alpha,
    out MTSDFSample msdf_out,
    float2 glyph_uv,            // direct atlas UV
    float4 atlas_rect,
    float opacity_mult,
    EffectParams params,
    uint packed_info)
{
    uint outline_mode = UNPACK_OUTLINE_MODE(packed_info);

    float screen_px_range = compute_screen_px_range(glyph_uv);
    float aa_width_em = compute_aa_width_em(screen_px_range);
    MTSDFSample msdf = sample_mtsdf(glyph_uv, aa_width_em);

    float outline_masked_opacity = opacity_mult * params.text_color.a;
    float shadow_strength = params.shadow.w * params.shadow_color.a * outline_masked_opacity;

    [branch] if (shadow_strength > EPSILON)
    {
        apply_shadow_effect(accum_color, accum_alpha,
            glyph_uv, atlas_rect, aa_width_em, shadow_strength,
            params.shadow.xy, params.shadow.z,
            params.shadow_color);
    }

    [branch] if (params.outline.x > EPSILON)
    {
        apply_outline_effect(accum_color, accum_alpha,
            msdf.sd, msdf.sd_rounded, aa_width_em, outline_masked_opacity,
            params.outline.x, params.outline.y,
            params.outline_color, outline_mode);
    }

    // Stroke mode: skip main text fill
    float fill_mask = 1.0 - (float)outline_mode;

    apply_main_text(accum_color, accum_alpha,
        msdf.opacity, opacity_mult * fill_mask, params.text_color);

    msdf_out = msdf;
}

#endif // TYPOGRAPHY_EFFECTS_INCLUDED

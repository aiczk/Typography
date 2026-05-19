#ifndef TYPOGRAPHY_CURVE_INCLUDED
#define TYPOGRAPHY_CURVE_INCLUDED

// CurveBakedDrawer bakes 8 uniform samples of an AnimationCurve as DFT
// coefficients laid out as:
//   data0 = (a0, a1, b1, a2)   data1 = (b2, a3, b3, a4)
// where curve(t) = a0 + Σₖ₌₁³ (aₖ·cos(2πkt) + bₖ·sin(2πkt)) + a₄·cos(2π·4·t).
//
// Why Fourier instead of Catmull-Rom:
//   * Naturally periodic — no wrap kink at t=0/t=1 seam, no rewind, no fade
//     hacks. The basis functions are cyclic by definition.
//   * C∞ continuous — analytical derivative reuses the same sin/cos values
//     so per-vertex rotation is smooth at every t.
//   * GPU-friendly — modern hardware runs sincos in a single SFU cycle
//     so 4 sincos pairs cost less than the dynamic-array indexing the
//     8-point Catmull-Rom path required.

// Pack the four (sin, cos) pairs for frequencies 1..4 into two float4s so the
// sincos work is computed once per t and shared across all three axes.
struct FourierBasis
{
    float4 cosines;  // (cos(w), cos(2w), cos(3w), cos(4w))
    float4 sines;    // (sin(w), sin(2w), sin(3w), sin(4w))
};

inline FourierBasis make_fourier_basis(float t)
{
    float w = TWO_PI * t;
    float4 angles = w * float4(1.0, 2.0, 3.0, 4.0);
    FourierBasis fb;
    sincos(angles, fb.sines, fb.cosines);
    return fb;
}

// Evaluate Σ aₖ·cos + bₖ·sin from the precomputed basis. The DC (a0) lives
// in data0.x; (a1,b1,a2) in data0.yzw; (b2,a3,b3) in data1.xyz; a4 in data1.w.
inline float eval_fourier(float4 data0, float4 data1, FourierBasis fb)
{
    float4 a_terms = float4(data0.y, data0.w, data1.y, data1.w);  // a1, a2, a3, a4
    float4 b_terms = float4(data0.z, data1.x, data1.z, 0.0);      // b1, b2, b3, 0
    return data0.x + dot(a_terms, fb.cosines) + dot(b_terms, fb.sines);
}

// d/dt of eval_fourier. Each kth term contributes 2πk·(-aₖ·sin + bₖ·cos).
inline float eval_fourier_derivative(float4 data0, float4 data1, FourierBasis fb)
{
    float4 a_terms = float4(data0.y, data0.w, data1.y, data1.w);
    float4 b_terms = float4(data0.z, data1.x, data1.z, 0.0);
    float4 k_scale = float4(1.0, 2.0, 3.0, 4.0);
    return TWO_PI * dot(k_scale, b_terms * fb.cosines - a_terms * fb.sines);
}

float sample_baked_curve(float4 data0, float4 data1, float t)
{
    return eval_fourier(data0, data1, make_fourier_basis(t));
}

float sample_baked_curve_derivative(float4 data0, float4 data1, float t)
{
    return eval_fourier_derivative(data0, data1, make_fourier_basis(t));
}

float3 sample_baked_curve_3d(float normalized_pos, float phase,
    float4 dataX0, float4 dataX1, float4 dataY0, float4 dataY1, float4 dataZ0, float4 dataZ1)
{
    // Single sincos batch shared across XYZ — 4 sincos calls instead of 12.
    FourierBasis fb = make_fourier_basis(frac(normalized_pos + phase));
    float3 offset;
    offset.x = eval_fourier(dataX0, dataX1, fb) * 2.0 - 1.0;
    offset.y = eval_fourier(dataY0, dataY1, fb) * 2.0 - 1.0;
    offset.z = eval_fourier(dataZ0, dataZ1, fb) * 2.0 - 1.0;
    return offset;
}

float3 sample_baked_tangent_3d(float normalized_pos, float phase,
    float4 dataX0, float4 dataX1, float4 dataY0, float4 dataY1, float4 dataZ0, float4 dataZ1)
{
    FourierBasis fb = make_fourier_basis(frac(normalized_pos + phase));
    float3 tangent;
    tangent.x = eval_fourier_derivative(dataX0, dataX1, fb) * 2.0;
    tangent.y = eval_fourier_derivative(dataY0, dataY1, fb) * 2.0;
    tangent.z = eval_fourier_derivative(dataZ0, dataZ1, fb) * 2.0;
    return tangent;
}

struct CurveDeform
{
    float3 position_offset;
    float rotation_z;
};

// Caller must gate on curve_intensity > EPSILON.
inline CurveDeform calculate_curve_deform(
    float normalized_pos,
    uint char_count,
    float curve_intensity,
    float curve_rotation,
    float curve_speed,
    float curve_offset,
    float4 curve_center,
    float time,
    float4 curve_x_0, float4 curve_x_1,
    float4 curve_y_0, float4 curve_y_1,
    float4 curve_z_0, float4 curve_z_1)
{
    CurveDeform result;
    float curve_time = time * curve_speed + curve_offset;
    float curve_delta = rcp(max((float)char_count - 1.0, 1.0));

    float3 curve_sample = sample_baked_curve_3d(normalized_pos, curve_time,
        curve_x_0, curve_x_1, curve_y_0, curve_y_1, curve_z_0, curve_z_1);
    result.position_offset = (curve_sample - curve_center.xyz) * curve_intensity * TEXT_GLYPH_SCALE;

    if (curve_rotation > EPSILON)
    {
        // analytical * curve_delta matches the magnitude that the original
        // forward finite-difference produced, preserving the artist-tuned
        // ratio between curve tangent and the horizontal bias.
        // atan(y/x) with clamped positive x stays in [-π/2, +π/2], avoiding
        // atan2's branch cut at the backward direction.
        float3 analytical_tangent = sample_baked_tangent_3d(normalized_pos, curve_time,
            curve_x_0, curve_x_1, curve_y_0, curve_y_1, curve_z_0, curve_z_1);
        float3 curve_tangent = analytical_tangent * curve_intensity * curve_delta
                             + float3(curve_delta, 0, 0);
        float dx = max(curve_tangent.x, 1e-6);
        result.rotation_z = atan(curve_tangent.y / dx) * curve_rotation;
    }
    else
    {
        result.rotation_z = 0.0;
    }

    return result;
}

#endif // TYPOGRAPHY_CURVE_INCLUDED

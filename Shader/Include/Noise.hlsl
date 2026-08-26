#ifndef TYPOGRAPHY_NOISE_INCLUDED
#define TYPOGRAPHY_NOISE_INCLUDED

// Portions of this file are based on PCG hash, Hash without Sine, and
// simplex-noise implementations distributed under the MIT License.
// See THIRD-PARTY-LICENSES.md for source links, copyright notices, and terms.

// PCG Hash (Jarzynski & Olano, JCGT 2020)
// Best balance of quality and performance for GPU rendering
// ~3-4 cycles, passes PractRand statistical tests
inline uint pcg_hash(uint input)
{
    uint state = input * 747796405u + 2891336453u;
    uint word = ((state >> ((state >> 28u) + 4u)) ^ state) * 277803737u;
    return (word >> 22u) ^ word;
}

inline uint2 pcg2d(uint2 v)
{
    v = v * 1664525u + 1013904223u;
    v.x += v.y * 1664525u;
    v.y += v.x * 1664525u;
    v = v ^ (v >> 16u);
    v.x += v.y * 1664525u;
    v.y += v.x * 1664525u;
    v = v ^ (v >> 16u);
    return v;
}

// PCG-based 2D hash: better distribution than arithmetic, ~4 cycles.
float2 hash22(float2 p)
{
    uint2 q = pcg2d(asuint(p));
    return float2(q) * (1.0 / 4294967296.0);
}

inline float3 hash31(float p)
{
    float3 p3 = frac(float3(p, p, p) * float3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yzx + 33.33);
    return frac((p3.xxy + p3.yzz) * p3.zyx);
}

// PCG 3D hash — same ~5 cycle cost as Hoskins arithmetic but Pareto-frontier
// quality (Jarzynski & Olano, JCGT 2020). Reduces banding/streaking artifacts
// in simplex3d, turbulence, and marble noise modes.
inline uint3 pcg3d(uint3 v)
{
    v = v * 1664525u + 1013904223u;
    v.x += v.y * v.z; v.y += v.z * v.x; v.z += v.x * v.y;
    v ^= v >> 16u;
    v.x += v.y * v.z; v.y += v.z * v.x; v.z += v.x * v.y;
    return v;
}

float3 hash33(float3 p)
{
    uint3 q = pcg3d(asuint(p));
    return float3(q) * (1.0 / 4294967296.0);
}

// Returns value in range [-1, 1]
float simplex2d(float2 p)
{
    const float K1 = 0.366025404; // (sqrt(3)-1)/2
    const float K2 = 0.211324865; // (3-sqrt(3))/6

    float2 i = floor(p + (p.x + p.y) * K1);
    float2 a = p - i + (i.x + i.y) * K2;
    float2 o = (a.x > a.y) ? float2(1.0, 0.0) : float2(0.0, 1.0);
    float2 b = a - o + K2;
    float2 c = a - 1.0 + 2.0 * K2;

    float3 h = max(0.5 - float3(dot(a,a), dot(b,b), dot(c,c)), 0.0);
    h = h * h * h * h;

    float3 n = float3(
        dot(a, hash22(i) * 2.0 - 1.0),
        dot(b, hash22(i + o) * 2.0 - 1.0),
        dot(c, hash22(i + 1.0) * 2.0 - 1.0)
    );

    return dot(n, h) * 70.0;
}

// p.xy = position, p.z = time (for time-animated effects)
float simplex3d(float3 p)
{
    const float F3 = 0.333333333;
    const float G3 = 0.166666667;

    float3 s = floor(p + dot(p, float3(F3, F3, F3)));
    float3 x = p - s + dot(s, float3(G3, G3, G3));

    float3 e = step(float3(0.0, 0.0, 0.0), x - x.yzx);
    float3 i1 = e * (1.0 - e.zxy);
    float3 i2 = 1.0 - e.zxy * (1.0 - e);

    float3 x1 = x - i1 + G3;
    float3 x2 = x - i2 + 2.0 * G3;
    float3 x3 = x - 1.0 + 3.0 * G3;

    float4 w = max(0.6 - float4(dot(x,x), dot(x1,x1), dot(x2,x2), dot(x3,x3)), 0.0);
    w = w * w * w * w;

    // Use hash33 for full 3D gradient coverage. Earlier hash22(...).xyy collapsed
    // gradients to a 2D plane and produced visible diagonal banding when the z axis
    // (e.g., time) varied slowly relative to xy.
    float4 d = float4(
        dot(x,  hash33(s)              * 2.0 - 1.0),
        dot(x1, hash33(s + i1)         * 2.0 - 1.0),
        dot(x2, hash33(s + i2)         * 2.0 - 1.0),
        dot(x3, hash33(s + 1.0)        * 2.0 - 1.0)
    );

    return dot(d, w) * 52.0;
}

// 3-Channel variant: shares grid + hash lookups across 3 output channels via
// permuted gradients (4 hash33 calls instead of 12).
float3 simplex3d_vec3(float3 p)
{
    const float F3 = 0.333333333;
    const float G3 = 0.166666667;

    float3 s = floor(p + dot(p, float3(F3, F3, F3)));
    float3 x = p - s + dot(s, float3(G3, G3, G3));

    float3 e = step(float3(0.0, 0.0, 0.0), x - x.yzx);
    float3 i1 = e * (1.0 - e.zxy);
    float3 i2 = 1.0 - e.zxy * (1.0 - e);

    float3 x1 = x - i1 + G3;
    float3 x2 = x - i2 + 2.0 * G3;
    float3 x3 = x - 1.0 + 3.0 * G3;

    float4 w = max(0.6 - float4(dot(x,x), dot(x1,x1), dot(x2,x2), dot(x3,x3)), 0.0);
    w *= w; w *= w;

    float3 g0 = hash33(s) * 2.0 - 1.0;
    float3 g1 = hash33(s + i1) * 2.0 - 1.0;
    float3 g2 = hash33(s + i2) * 2.0 - 1.0;
    float3 g3 = hash33(s + 1.0) * 2.0 - 1.0;

    float4 d0 = float4(dot(x, g0),     dot(x1, g1),     dot(x2, g2),     dot(x3, g3));
    float4 d1 = float4(dot(x, g0.yzx), dot(x1, g1.yzx), dot(x2, g2.yzx), dot(x3, g3.yzx));
    float4 d2 = float4(dot(x, g0.zxy), dot(x1, g1.zxy), dot(x2, g2.zxy), dot(x3, g3.zxy));

    return float3(dot(d0, w), dot(d1, w), dot(d2, w)) * 52.0;
}

// Domain-warped simplex (NOT a true divergence-free curl).
// Renamed from curl_noise_animated: the original name overstated the math.
// Real 2D curl needs analytic ∂N/∂x, ∂N/∂y; this only swaps two noise
// channels into a perpendicular pair, which is visually flow-like but is
// not divergence-free. Cheaper than true curl and indistinguishable for
// the small advection used by the text noise effect.
float flow_noise_animated(float2 p, float time)
{
    float3 n = simplex3d_vec3(float3(p, time));
    float2 warp = float2(-n.y, n.x);

    float2 warped_p = p + warp * 0.5;
    return simplex3d(float3(warped_p, time * 0.7)) * 0.5 + 0.5;
}

float fbm_animated(float2 p, float time, int octaves)
{
    float value = 0.0;
    float amplitude = 0.5;
    float frequency = 1.0;

    [unroll(4)]
    for (int i = 0; i < octaves; i++)
    {
        value += amplitude * simplex3d(float3(p * frequency, time + i * 0.5));
        frequency *= 2.0;
        amplitude *= 0.5;
    }

    return value;
}

float3 fbm3d_vec3(float3 p, int octaves, float multiplier, float scale)
{
    float3 value = 0.0;
    float amplitude = 1.0;
    float frequency = 1.0;
    float total_amplitude = 0.0;

    [unroll(4)]
    for (int i = 0; i < octaves; i++)
    {
        value += amplitude * simplex3d_vec3(p * frequency);
        total_amplitude += amplitude;
        amplitude *= multiplier;
        frequency *= scale;
    }

    return value / total_amplitude;
}

// abs(noise) summed → sharp valleys (fire, smoke).
float turbulence_animated(float2 p, float time, int octaves)
{
    float value = 0.0;
    float amplitude = 0.5;
    float frequency = 1.0;

    [unroll(4)]
    for (int i = 0; i < octaves; i++)
    {
        value += amplitude * abs(simplex3d(float3(p * frequency, time + i * 0.5)));
        frequency *= 2.0;
        amplitude *= 0.5;
    }

    return value;
}

// 1 - abs(noise) → sharp ridges (lightning, cracks).
float ridged_animated(float2 p, float time, int octaves)
{
    float value = 0.0;
    float amplitude = 0.5;
    float frequency = 1.0;
    float prev = 1.0;

    [unroll(4)]
    for (int i = 0; i < octaves; i++)
    {
        float n = 1.0 - abs(simplex3d(float3(p * frequency, time + i * 0.5)));
        n = n * n;
        value += n * amplitude * prev;
        prev = n;
        frequency *= 2.0;
        amplitude *= 0.5;
    }

    return value;
}

// sine wave modulated by turbulence — classic marble pattern.
float marble_animated(float2 p, float time, int octaves, float turbulence_scale)
{
    float turb = turbulence_animated(p, time, octaves) * turbulence_scale;
    return sin(p.x * 3.0 + turb * 5.0) * 0.5 + 0.5;
}

#endif // TYPOGRAPHY_NOISE_INCLUDED

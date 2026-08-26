#ifndef TYPOGRAPHY_PATH_INCLUDED
#define TYPOGRAPHY_PATH_INCLUDED

#define PATH_SHAPE_OFF        0
#define PATH_SHAPE_CIRCLE     1
#define PATH_SHAPE_RECTANGLE  2

struct PathShapeResult
{
    float3 position;   // em-space, glyph center on perimeter
    float3 tangent;    // unit, path velocity direction
};

inline PathShapeResult evaluate_path_shape(int mode, float t, float2 size)
{
    PathShapeResult r;
    r.position = float3(0, 0, 0);
    r.tangent  = float3(1, 0, 0);
    t = frac(t);

    if (mode == PATH_SHAPE_CIRCLE)
    {
        float angle = t * TWO_PI - PI * 0.5;
        float c = cos(angle), s = sin(angle);
        r.position = float3(c * size.x, s * size.y, 0) * 0.5;
        float3 ct = float3(-s * size.x, c * size.y, 0);
        r.tangent  = ct * rsqrt(max(dot(ct, ct), 1e-12));
    }
    else if (mode == PATH_SHAPE_RECTANGLE)
    {
        float w = max(size.x, EPSILON);
        float h = max(size.y, EPSILON);
        float perim = 2.0 * (w + h);
        float d = t * perim;

        if (d < w)
        {
            r.position = float3(-w * 0.5 + d, -h * 0.5, 0);
            r.tangent  = float3(1, 0, 0);
        }
        else if (d < w + h)
        {
            r.position = float3(w * 0.5, -h * 0.5 + (d - w), 0);
            r.tangent  = float3(0, 1, 0);
        }
        else if (d < 2.0 * w + h)
        {
            r.position = float3(w * 0.5 - (d - w - h), h * 0.5, 0);
            r.tangent  = float3(-1, 0, 0);
        }
        else
        {
            r.position = float3(-w * 0.5, h * 0.5 - (d - 2.0 * w - h), 0);
            r.tangent  = float3(0, -1, 0);
        }
    }

    return r;
}

inline float3 evaluate_path_position(int mode, float t, float2 size)
{
    t = frac(t);
    if (mode == PATH_SHAPE_CIRCLE)
    {
        float angle = t * TWO_PI - PI * 0.5;
        float c, s;
        sincos(angle, s, c);
        return float3(c * size.x, s * size.y, 0) * 0.5;
    }

    float w = max(size.x, EPSILON);
    float h = max(size.y, EPSILON);
    float d = t * (2.0 * (w + h));
    if (d < w) return float3(-w * 0.5 + d, -h * 0.5, 0);
    if (d < w + h) return float3(w * 0.5, -h * 0.5 + (d - w), 0);
    if (d < 2.0 * w + h) return float3(w * 0.5 - (d - w - h), h * 0.5, 0);
    return float3(-w * 0.5, h * 0.5 - (d - 2.0 * w - h), 0);
}

#endif

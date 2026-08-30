// UNITY_SHADER_NO_UPGRADE
Shader "GekikaraStore/dev/Particler"
{
    Properties
    {
        [HideInInspector] shader_is_using_thry_editor("", Float) = 0
        [HideInInspector] shader_master_label("<b><i><color=#858585>P</color><color=#A2A2A2>a</color><color=#BFBFBF>r</color><color=#DCDCDC>t</color><color=#FAFAFA>i</color><color=#DCDCDC>c</color><color=#BFBFBF>l</color><color=#A2A2A2>e</color><color=#858585>r</color></i></b>", Float) = 0
        [ThryShaderOptimizerLockButton] _ShaderOptimizerEnabled ("", Int) = 0

        [HideInInspector] m_start_camera_setting ("Camera Settings--{button_help:{action:{type:URL,data:https://typography.aiczk.com/common/camera-settings/}}}", Float) = 0
            [Vector3] _CameraPosition ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _CameraRotation ("Rotation", Vector) = (0, 0, 0, 0)
            _CameraFOV ("FOV", Range(10, 120)) = 60.0
            _VRScreenDistance ("VR Screen Distance", Range(0.5, 5)) = 1.2
        [HideInInspector] m_end_camera_setting ("Camera Settings", Float) = 0

        [HideInInspector][ToggleUI] _Use ("", Float) = 0
        [HideInInspector] m_start_particle ("Particle--{reference_property:_Use,button_help:{action:{type:URL,data:https://typography.aiczk.com/particler/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _Space ("Space", Int) = 0
            [StylizedLargeTexture][NoScaleOffset] _MainTex ("Main Tex", 2D) = "white" {}

            [HideInInspector] m_start_emission ("Emission--{button_help:{action:{type:URL,data:https://typography.aiczk.com/particler/emission/}}}", Float) = 0
                _BirthRate ("Birth Rate", Float) = 2
                _Longevity ("Longevity (sec)", Float) = 1
                [Enum(Continuous, 0, Burst, 1)] _EmissionMode ("Mode", Int) = 0
                _MaxParticles ("Max Particles", Range(1, 65535)) = 1000
                _EmitProgress ("Emit Progress --{condition_showS:(_EmissionMode==1)}", Range(0, 1)) = 0
                _SpawnSpread ("Spawn Spread --{condition_showS:(_EmissionMode==1)}", Range(0, 1)) = 0
                _SimulationSpeed ("Simulation Speed", Float) = 1
            [HideInInspector] m_end_emission ("Emission", Float) = 0

            [HideInInspector] m_start_producer ("Producer--{button_help:{action:{type:URL,data:https://typography.aiczk.com/particler/producer/}}}", Float) = 0
                [Vector3] _ProducerPosition ("Position", Vector) = (0, 0, 0, 0)
                [Vector3] _Radius ("Radius", Vector) = (0.5, 0.5, 0.5, 0)
            [HideInInspector] m_end_producer ("Producer", Float) = 0

            [HideInInspector] m_start_physics ("Physics--{button_help:{action:{type:URL,data:https://typography.aiczk.com/particler/physics/}}}", Float) = 0
                [ThryWideEnum(Explosive, 0, Direction Axis, 1, Cone Axis, 2, Viscouse, 3, Twirl, 4, Twirly, 5, Vortex, 6, Fire, 7, Jet Sideways, 8, Fractal Omni, 9, Fractal Uni, 10)] _Animation ("Animation", Int) = 0
                _Velocity ("Velocity", Float) = 1
                [Vector3] _ProducerVelocity ("Producer Velocity", Vector) = (0, 0, 0, 0)
                _InheritVelocity ("Inherit Velocity (%)", Float) = 0
                _Gravity ("Gravity", Float) = 1
                _Resistance ("Resistance", Range(0, 8)) = 0
                _Extra ("Extra", Float) = 0.5
                _ExtraAngle ("Extra Angle", Float) = 0
                [Vector3] _DirectionAxis ("Direction Axis (rot)", Vector) = (0, 0, 0, 0)
                [Vector3] _GravityVector ("Gravity Vector", Vector) = (0, -1, 0, 0)
            [HideInInspector] m_end_physics ("Physics", Float) = 0

            [HideInInspector] m_start_particle_appearance ("Particle--{button_help:{action:{type:URL,data:https://typography.aiczk.com/particler/particle/}}}", Float) = 0
                [Min(0)] _Size ("Size", Float) = 0.1
                [TypographyBakedCurve] _CurveSize ("Size Curve", Int) = 0
                [HideInInspector] _CurveDataSize_0 ("", Vector) = (1, 0, 0, 0)
                [HideInInspector] _CurveDataSize_1 ("", Vector) = (0, 0, 0, 0)
                _SizeVariation ("Size Variation", Range(0, 1)) = 0
                _Stretch ("Motion Stretch", Float) = 0
                [Gradient][NoScaleOffset] _LifeRamp ("Life Ramp (RGBA)", 2D) = "white" {}
                [HDR] _Tint ("Tint", Color) = (1, 1, 1, 1)
            [HideInInspector] m_end_particle_appearance ("Particle", Float) = 0

            [HideInInspector] m_start_extras ("Extras--{button_help:{action:{type:URL,data:https://typography.aiczk.com/particler/extras/}}}", Float) = 0
                [HideInInspector] m_start_depth_cue ("Depth Cue", Float) = 0
                    [Enum(None, 0, Fade, 1, Fog, 2)] _DepthCueMode ("Mode", Int) = 0
                    _DepthCueStart ("Start Distance", Float) = 5
                    _DepthCueEnd ("End Distance", Float) = 20
                    [HDR] _DepthCueColor ("Fog Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_depth_cue ("Depth Cue", Float) = 0
                _HoldRelease ("Hold Release", Range(0, 1)) = 0
                _RandomSeed ("Random Seed", Int) = 12345
            [HideInInspector] m_end_extras ("Extras", Float) = 0
        [HideInInspector] m_end_particle ("", Float) = 0

        [HideInInspector] m_start_rendering_settings ("Rendering Settings--{button_help:{action:{type:URL,data:https://typography.aiczk.com/common/rendering-settings/}}}", Float) = 0
            [Enum(UnityEngine.Rendering.CullMode)] _Cull ("Cull", Float) = 2
            [Enum(UnityEngine.Rendering.CompareFunction)] _ZTest ("ZTest", Float) = 4
            [Enum(UnityEngine.Rendering.BlendMode)] _SourceBlend ("Source Blend", Float) = 1
            [Enum(UnityEngine.Rendering.BlendMode)] _DestinationBlend ("Destination Blend", Float) = 1
            [Enum(Off, 0, On, 1)] _ZWrite ("ZWrite", Int) = 0
            [Enum(Off, 0, On, 15)] _ColorMask ("Color Mask", Int) = 15
            _AlphaCutoff ("Alpha Cutoff", Range(0, 1)) = 0.01
            _FadeDistance ("Fade Distance", Float) = 200

            [HideInInspector] m_start_stencil_settings ("Stencil--{button_help:{action:{type:URL,data:https://typography.aiczk.com/common/stencil/}}}", Float) = 0
                [IntRange] _ParticleStencilRef ("Reference", Range(0, 255)) = 0
                [IntRange] _ParticleStencilReadMask ("Read Mask", Range(0, 255)) = 255
                [IntRange] _ParticleStencilWriteMask ("Write Mask", Range(0, 255)) = 255
                [Enum(UnityEngine.Rendering.CompareFunction)] _ParticleStencilComp ("Compare", Float) = 8
                [Enum(UnityEngine.Rendering.StencilOp)] _ParticleStencilPass ("Pass", Float) = 0
                [Enum(UnityEngine.Rendering.StencilOp)] _ParticleStencilFail ("Fail", Float) = 0
                [Enum(UnityEngine.Rendering.StencilOp)] _ParticleStencilZFail ("ZFail", Float) = 0
            [HideInInspector] m_end_stencil_settings ("Stencil", Float) = 0
        [HideInInspector] m_end_rendering_settings ("Rendering Settings", Float) = 0

    }

    CustomEditor "Thry.ShaderEditor"

    SubShader
    {
        Tags
        {
            "RenderType"        = "Transparent"
            "Queue"             = "Transparent+2"
            "DisableBatching"   = "True"
            "ForceNoShadowCasting" = "True"
            "IgnoreProjector"   = "True"
            "VRCFallback"       = "Hidden"
        }

        Pass
        {
            Name "Particle"
            Blend [_SourceBlend] [_DestinationBlend]
            ZWrite [_ZWrite]
            ZTest [_ZTest]
            Cull [_Cull]
            ColorMask [_ColorMask]

            Stencil
            {
                Ref       [_ParticleStencilRef]
                ReadMask  [_ParticleStencilReadMask]
                WriteMask [_ParticleStencilWriteMask]
                Comp      [_ParticleStencilComp]
                Pass      [_ParticleStencilPass]
                Fail      [_ParticleStencilFail]
                ZFail     [_ParticleStencilZFail]
            }

            CGPROGRAM
            #pragma vertex   vert
            #pragma fragment frag
            #pragma target   4.5
            #pragma multi_compile_instancing
            #pragma fragmentoption ARB_precision_hint_fastest
            #pragma skip_variants DYNAMICLIGHTMAP_ON LIGHTMAP_ON LIGHTMAP_SHADOW_MIXING DIRLIGHTMAP_COMBINED SHADOWS_SHADOWMASK

            #include "UnityCG.cginc"

            // One variable per line — Thry's Lock In Optimizer rewrites comma-separated decls into invalid HLSL.
            float4 _CameraPosition;
            float4 _CameraRotation;
            float  _CameraFOV;
            float  _VRScreenDistance;
            float  _FadeDistance;
            float  _AlphaCutoff;

            #include "Include/Constants.hlsl"
            #include "Include/Core.hlsl"
            #include "Include/Noise.hlsl"
            #include "Include/Curve.hlsl"

            struct ParticleLayer
            {
                int   use;
                int   space;          // 0=Screen, 1=World
                int   emission_mode;  // 0=Continuous, 1=Burst
                int   animation;      // 0..10
                int   max_particles;
                int   random_seed;
                float birth_rate, longevity, emit_progress, spawn_spread, sim_speed;
                float3 producer_position, radius;
                float velocity, inherit_velocity, gravity, resistance, extra, extra_angle, hold_release;
                float3 direction_axis, gravity_vector, producer_velocity;
                float size, size_variation, stretch;
            };

            int    _Use;
            int    _Space;
            int    _EmissionMode;
            int    _Animation;
            int    _MaxParticles;
            int    _RandomSeed;
            sampler2D _MainTex;
            float  _BirthRate;
            float  _Longevity;
            float  _EmitProgress;
            float  _SpawnSpread;
            float  _SimulationSpeed;
            float4 _ProducerPosition;
            float4 _Radius;
            float  _Velocity;
            float  _InheritVelocity;
            float  _Gravity;
            float  _Resistance;
            float  _Extra;
            float  _ExtraAngle;
            float4 _DirectionAxis;
            float4 _GravityVector;
            float4 _ProducerVelocity;
            float  _HoldRelease;
            float  _Size;
            float4 _CurveDataSize_0;
            float4 _CurveDataSize_1;
            float  _SizeVariation;
            float  _Stretch;
            int    _DepthCueMode;
            float  _DepthCueStart;
            float  _DepthCueEnd;
            float4 _DepthCueColor;
            float4 _Tint;
            sampler2D _LifeRamp;

            ParticleLayer load_particle()
            {
                ParticleLayer L = (ParticleLayer)0;
                L.use = _Use;
                L.space = _Space;
                L.emission_mode = _EmissionMode;
                L.animation = _Animation;
                L.max_particles = _MaxParticles;
                L.random_seed = _RandomSeed;
                L.birth_rate = _BirthRate;
                L.longevity = max(_Longevity, 1e-3);
                L.emit_progress = _EmitProgress;
                L.spawn_spread = _SpawnSpread;
                L.sim_speed = _SimulationSpeed;
                L.producer_position = _ProducerPosition.xyz;
                L.radius = _Radius.xyz;
                L.velocity = _Velocity;
                L.inherit_velocity = _InheritVelocity;
                L.gravity = _Gravity;
                L.resistance = _Resistance;
                L.extra = _Extra;
                L.extra_angle = _ExtraAngle;
                L.direction_axis = _DirectionAxis.xyz;
                L.gravity_vector = _GravityVector.xyz;
                L.producer_velocity = _ProducerVelocity.xyz;
                L.hold_release = _HoldRelease;
                L.size = _Size;
                L.size_variation = _SizeVariation;
                L.stretch = _Stretch;
                return L;
            }

            struct appdata_particle
            {
                uint vid : SV_VertexID;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            struct v2f
            {
                float4 vertex : SV_POSITION;
                float2 uv     : TEXCOORD0;
                nointerpolation uint packed : TEXCOORD1;
                nointerpolation float fade   : TEXCOORD2;
                UNITY_VERTEX_OUTPUT_STEREO
            };

            #define PARTICLE_CULL_VERTEX(o) { o.vertex = float4(0,0,-1,1); o.uv = 0; o.packed = 0; return o; }

            void rand8(uint seed, out float r0, out float r1, out float r2, out float r3,
                       out float r4, out float r5, out float r6, out float r7)
            {
                uint h = pcg_hash(seed);
                const float inv = 1.0 / 4294967296.0;
                r0 = float(h) * inv;
                h ^= h >> 17; h *= 0xed5ad4bbu;
                r1 = float(h) * inv;
                h ^= h >> 11; h *= 0xac4c1b51u;
                r2 = float(h) * inv;
                h ^= h >> 15; h *= 0x31848babu;
                r3 = float(h) * inv;
                h ^= h >> 14; h *= 0xed5ad4bbu;
                r4 = float(h) * inv;
                h ^= h >> 11; h *= 0xac4c1b51u;
                r5 = float(h) * inv;
                h ^= h >> 15; h *= 0x31848babu;
                r6 = float(h) * inv;
                h ^= h >> 14; h *= 0xed5ad4bbu;
                r7 = float(h) * inv;
            }

            // Approximate cube root via IEEE 754 bit trick (~5% error).
            // Bit trick produces ~1.9e-13 (non-zero) at x=0; guard so the ellipsoid
            // sample keeps the center particle at radius 0.
            inline float approx_cbrt(float x)
            {
                return (x < 1e-12) ? 0.0 : asfloat(asuint(x) / 3u + 0x2A555556u);
            }

            // Uniform direction on the unit sphere from two seeds.
            inline float3 unit_sphere_dir(float r1, float r2)
            {
                float z = r1 * 2.0 - 1.0;
                float phi = r2 * TWO_PI;
                float s = sqrt(saturate(1.0 - z * z));
                float c, sn; sincos(phi, sn, c);
                return float3(s * c, z, s * sn);
            }

            // Volume-uniform point inside the producer ellipsoid.
            inline float3 producer_sample(float3 center, float3 radius, float r1, float r2, float r3)
            {
                return center + radius * (unit_sphere_dir(r1, r2) * approx_cbrt(r3));
            }

            // Per-particle speed multiplier for Explosive ('random speed').
            inline float rand_speed(float r) { return lerp(0.5, 1.5, r); }

            bool particle_is_alive(ParticleLayer p, int id, out float burst_age)
            {
                burst_age = 0.0;
                if (p.emission_mode == 0)
                {
                    int live = (int)round(clamp(p.birth_rate * p.longevity, 0.0, (float)p.max_particles));
                    return id < live;
                }
                float birth = ((float)id / max((float)p.max_particles - 1.0, 1.0)) * p.spawn_spread;
                float a = (p.emit_progress - birth) / max(1.0 - p.spawn_spread, 1e-4);
                burst_age = saturate(a);
                return (a >= 0.0) && (a <= 1.0);
            }

            // Explosive (mode 0): radial omnidirectional, random per-particle speed.
            inline float3 explosive_v0(float r1, float r2, float r3, float velocity)
            {
                return unit_sphere_dir(r1, r2) * velocity * rand_speed(r3);
            }

            inline float3 rotate_around_axis(float3 v, float3 axis, float angle)
            {
                float s, c; sincos(angle, s, c);
                return v * c + cross(axis, v) * s + axis * dot(axis, v) * (1.0 - c); // Rodrigues; axis must be unit
            }

            // Exact trajectory under constant accel `a` with linear (Stokes) drag `k`. Terminal velocity a/k.
            inline float3 ballistic_trajectory(float3 v0, float3 a, float k, float t)
            {
                if (k < 1e-4)
                    return v0 * t + 0.5 * a * t * t;
                float3 vinf = a / k;
                return vinf * t + (v0 - vinf) * ((1.0 - exp(-k * t)) / k);
            }

            // Direction within a cone of half-angle `half_angle` around `axis`.
            inline float3 cone_jet_dir(float3 axis, float3 t, float3 b, float half_angle, float r1, float r2)
            {
                float az = r1 * TWO_PI;
                float polar = half_angle * sqrt(r2);
                float sp, cp; sincos(polar, sp, cp);
                float sa, ca; sincos(az, sa, ca);
                return axis * cp + (t * ca + b * sa) * sp;
            }

            // Direction on a cone shell at `half_angle`, scattered inward/outward by `jitter`.
            inline float3 cone_shell_dir(float3 axis, float3 t, float3 b, float half_angle, float jitter, float r1, float r2)
            {
                float az = r1 * TWO_PI;
                float polar = half_angle + (r2 - 0.5) * jitter * half_angle;
                float sp, cp; sincos(polar, sp, cp);
                float sa, ca; sincos(az, sa, ca);
                return axis * cp + (t * ca + b * sa) * sp;
            }

            inline float3 safe_direction(float3 value, float3 fallback)
            {
                float len_sq = dot(value, value);
                return (len_sq > 1e-8) ? value * rsqrt(len_sq) : fallback;
            }

            // Jet Sideways has no useful trajectory while the producer is stationary.
            inline float3 jet_sideways_v0(float3 producer_velocity, float velocity, float randomness,
                                           float r1, float r2)
            {
                float producer_speed = length(producer_velocity);
                if (producer_speed < 1e-5)
                    return float3(0, 0, 0);

                float3 forward = producer_velocity / producer_speed;
                float3 reference = (abs(forward.y) < 0.99) ? float3(0, 1, 0) : float3(1, 0, 0);
                float3 sideways = normalize(cross(forward, reference));
                float3 random_motion = unit_sphere_dir(r1, r2) * max(randomness, 0.0);
                return (sideways + random_motion) * (producer_speed * velocity);
            }

            // Extra Angle rotates through repeatable variants of the same fractal field.
            inline float3 fractal_model_offset(float angle_degrees)
            {
                float s, c; sincos(angle_degrees * DEG2_RAD, s, c);
                return (c - 1.0) * float3(17.0, 11.0, 5.0) + s * float3(7.0, 19.0, 13.0);
            }

            inline float3 fractal_field(float frequency_control, float model_angle,
                                        float r1, float r2, float r3)
            {
                float frequency = lerp(0.5, 3.0, saturate(frequency_control));
                float3 domain = float3(r1, r2, r3) * (7.0 * frequency) + fractal_model_offset(model_angle);
                return fbm3d_vec3(domain, 3, 0.5, 2.0);
            }

            // CCPW Animation dispatch → final pre-camera position. Extra/ExtraAngle are mode-dependent.
            float3 animate_particle(ParticleLayer p, float3 spawn, float3 axis, float3 tangent, float3 bitangent,
                                    float3 accel, float3 inherited_velocity, float age, float age_time,
                                    float r3, float r5, float r6)
            {
                int m = p.animation;
                float3 result = spawn;

                [branch]
                if (m == PARTICLE_ANIMATION_TWIRL)
                {
                    float3 perp = normalize(tangent * (r3 * 2.0 - 1.0) + bitangent * (r5 * 2.0 - 1.0) + 1e-4);
                    float k = lerp(0.2, 4.0, saturate(p.extra));
                    float theta = p.velocity * (1.0 - exp(-k * age_time)) / k;
                    result = spawn + rotate_around_axis(perp, axis, theta) * p.velocity * age_time
                                 + 0.5 * accel * age_time * age_time;
                }
                else if (m == PARTICLE_ANIMATION_TWIRLY)
                {
                    float3 perp = normalize(tangent * (r3 * 2.0 - 1.0) + bitangent * (r5 * 2.0 - 1.0) + 1e-4);
                    float omega = p.extra_angle * DEG2_RAD;
                    float radius = p.velocity * age_time + p.extra;
                    result = spawn + rotate_around_axis(perp, axis, omega * age_time) * radius
                                 + 0.5 * accel * age_time * age_time;
                }
                else if (m == PARTICLE_ANIMATION_VORTEX)
                {
                    float3 perp = normalize(tangent * (r3 * 2.0 - 1.0) + bitangent * (r5 * 2.0 - 1.0) + 1e-4);
                    float k = lerp(0.2, 4.0, saturate(p.extra));
                    float omega = p.extra_angle * DEG2_RAD;
                    float theta = omega * (1.0 - exp(-k * age_time)) / k;
                    float radius = abs(p.velocity) * age_time * (0.3 + age_time);
                    result = spawn + axis * (p.velocity * age_time)
                                 + rotate_around_axis(perp, axis, theta) * radius;
                }
                else if (m == PARTICLE_ANIMATION_FIRE) // Positive Gravity drives upward along axis.
                {
                    float height = p.velocity * age_time + 0.5 * p.gravity * age_time * age_time;
                    float3 lateral = (tangent * sin(TWO_PI * age * 1.3 + r3 * TWO_PI)
                                    + bitangent * sin(TWO_PI * age * 0.9 + r5 * TWO_PI)) * p.extra;
                    result = spawn + axis * height + lateral;
                }
                else
                {
                    float3 v0;
                    [branch]
                    if (m == PARTICLE_ANIMATION_DIRECTION_AXIS)
                    {
                        float3 emission_direction = rotate_around_axis(tangent, axis, p.extra_angle * DEG2_RAD);
                        float3 emission_bitangent = normalize(cross(emission_direction, axis));
                        v0 = cone_jet_dir(emission_direction, axis, emission_bitangent,
                                          saturate(p.extra) * HALF_PI, r3, r5) * p.velocity;
                    }
                    else if (m == PARTICLE_ANIMATION_CONE_AXIS)  v0 = cone_shell_dir(axis, tangent, bitangent, p.extra_angle * DEG2_RAD, saturate(p.extra), r3, r5) * p.velocity;
                    else if (m == PARTICLE_ANIMATION_VISCOUSE)  v0 = unit_sphere_dir(r3, r5) * p.velocity * rand_speed(r6) * (1.0 - saturate(p.extra) * 0.8);
                    else if (m == PARTICLE_ANIMATION_JET_SIDEWAYS)  v0 = jet_sideways_v0(p.producer_velocity, p.velocity, p.extra, r3, r5);
                    else if (m == PARTICLE_ANIMATION_FRACTAL_OMNI || m == PARTICLE_ANIMATION_FRACTAL_UNI)
                    {
                        float3 field = fractal_field(p.extra, p.extra_angle, r3, r5, r6);
                        float speed = p.velocity * lerp(0.5, 1.5, saturate(length(field)));
                        if (m == PARTICLE_ANIMATION_FRACTAL_OMNI)
                            v0 = safe_direction(field, unit_sphere_dir(r3, r5)) * speed;
                        else
                        {
                            float3 direction = axis * (1.0 + field.y * 0.35)
                                             + tangent * (field.x * 0.75)
                                             + bitangent * (field.z * 0.75);
                            v0 = safe_direction(direction, axis) * speed;
                        }
                    }
                    else              v0 = explosive_v0(r3, r5, r6, p.velocity);

                    v0 += inherited_velocity;
                    result = spawn + ballistic_trajectory(v0, accel, p.resistance, age_time);
                }

                [branch]
                if (m >= PARTICLE_ANIMATION_TWIRL && m <= PARTICLE_ANIMATION_FIRE
                    && dot(inherited_velocity, inherited_velocity) > 1e-10)
                    result += ballistic_trajectory(inherited_velocity, float3(0, 0, 0), p.resistance, age_time);
                return result;
            }

            v2f vert(appdata_particle v)
            {
                UNITY_SETUP_INSTANCE_ID(v);

                v2f o;
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
                o.vertex = float4(0, 0, -1, 1);
                o.uv     = 0;
                o.packed = 0;
                o.fade   = 0;

                ParticleLayer p = load_particle();
                if (p.use < 0.5)
                    PARTICLE_CULL_VERTEX(o);

                int particle_id = (int)(v.vid >> 2);
                if (particle_id >= p.max_particles)
                    PARTICLE_CULL_VERTEX(o);

                float burst_age;
                if (!particle_is_alive(p, particle_id, burst_age))
                    PARTICLE_CULL_VERTEX(o);

                uint local_id = v.vid & 3u;
                float2 corner = float2((local_id >> 1) & 1u, local_id & 1u);
                uint seed = (uint)particle_id ^ ((uint)p.random_seed * 747796405u);
                float r0, r1, r2, r3, r4, r5, r6, r7;
                rand8(seed, r0, r1, r2, r3, r4, r5, r6, r7);

                float age = burst_age;
                [branch]
                if (p.emission_mode == 0)
                {
                    float t = _Time.y * p.sim_speed;
                    age = frac(t / p.longevity + frac(r4 + r0 * 0.61803));
                }
                float age_time = age * p.longevity;

                // Producer Velocity reconstructs where a stateless particle was born.
                float3 producer_at_birth = p.producer_position - p.producer_velocity * age_time;
                float3 spawn = producer_sample(producer_at_birth, p.radius, r0, r1, r2);
                float3 inherited_velocity = p.producer_velocity * (p.inherit_velocity * 0.01);

                float gv_len = length(p.gravity_vector);
                float3 accel = (gv_len > 1e-5) ? p.gravity_vector * (p.gravity / max(gv_len, 1e-5)) : float3(0, 0, 0);

                float3 axis = normalize(mul(rotation_matrix(p.direction_axis * DEG2_RAD), float3(0, 1, 0)));
                float3 tangent = normalize(cross(axis, (abs(axis.y) < 0.99) ? float3(0, 1, 0) : float3(1, 0, 0)));
                float3 bitangent = cross(axis, tangent);
                float motion_time = max(0.0, age_time - p.hold_release * p.longevity);
                float motion_age = motion_time / p.longevity;
                float3 pos = animate_particle(p, spawn, axis, tangent, bitangent, accel, inherited_velocity,
                                              motion_age, motion_time, r3, r5, r6);

                FourierBasis size_fb = make_fourier_basis(age);
                float size_t = max(0.0, eval_fourier(_CurveDataSize_0, _CurveDataSize_1, size_fb)) * max(p.size, 0.0);
                float2 final_size = (size_t * (1.0 + (r7 - 0.5) * 2.0 * p.size_variation)).xx;

                bool is_screen = (p.space == 0);
                float3 cam_pos = 0;
                float3x3 cam_rot_inv = IDENTITY_MATRIX3;
                float tan_half_fov = 1.0;
                float aspect = 1.0;
                float3 bb_right;
                float3 bb_up;
                float3 world_center;
                [branch]
                if (is_screen)
                {
                    cam_pos = _CameraPosition.xyz * CM_TO_METER_SCALE;
                    cam_rot_inv = transpose(rotation_matrix(_CameraRotation.xyz * DEG2_RAD));
                    tan_half_fov = tan(_CameraFOV * DEG2_RAD * 0.5);
                    #if defined(USING_STEREO_MATRICES)
                        aspect = VR_SCREEN_ASPECT;
                    #else
                        aspect = get_screen_aspect();
                    #endif
                    bb_right = cam_rot_inv._m00_m01_m02;
                    bb_up = cam_rot_inv._m10_m11_m12;
                    world_center = pos;
                }
                else
                {
                    bb_right = UNITY_MATRIX_V._m00_m01_m02;
                    bb_up = UNITY_MATRIX_V._m10_m11_m12;
                    world_center = mul(unity_ObjectToWorld, float4(pos, 1.0)).xyz;
                }
                float2 quad_size = 0.01 * final_size;

                float3 q_right = bb_right;
                float3 q_up    = bb_up;
                [branch]
                if (p.stretch > 1e-4)
                {
                    float dt = max(p.longevity * 0.02, 1e-3);
                    float at0 = max(motion_time - dt, 0.0);
                    float3 pos0 = animate_particle(p, spawn, axis, tangent, bitangent, accel, inherited_velocity,
                                                   at0 / p.longevity, at0, r3, r5, r6);
                    float3 wc0;
                    [branch]
                    if (is_screen)
                        wc0 = pos0;
                    else
                        wc0 = mul(unity_ObjectToWorld, float4(pos0, 1.0)).xyz;
                    float3 vel = (world_center - wc0) / dt;
                    float2 vel2 = float2(dot(vel, bb_right), dot(vel, bb_up));
                    float speed = length(vel2);
                    [branch]
                    if (speed > 1e-5)
                    {
                        float2 along = vel2 / speed;
                        q_right = bb_right * along.x + bb_up * along.y;
                        q_up    = bb_right * (-along.y) + bb_up * along.x;
                        quad_size.x *= (1.0 + p.stretch * speed);
                    }
                }

                float2 corner_offset = corner * 2.0 - 1.0;
                float3 world_pos = world_center + q_right * (corner_offset.x * quad_size.x) + q_up * (corner_offset.y * quad_size.y);
                [branch]
                if (is_screen)
                    o.vertex = project_custom_camera(world_pos, cam_pos, cam_rot_inv, tan_half_fov, aspect, _VRScreenDistance);
                else
                    o.vertex = project_world_space(world_pos);
                o.uv = corner;

                float dist;
                [branch]
                if (is_screen)
                    dist = length(world_center - cam_pos);
                else
                    dist = length(world_center - _WorldSpaceCameraPos);
                o.packed = (f32tof16(dist) & 0xFFFFu) | ((f32tof16(age) & 0xFFFFu) << 16);

                float fade_max = max(_FadeDistance, 1.0 + EPSILON);
                float fade_dist = distance(get_camera_position(), mul(unity_ObjectToWorld, float4(0, 0, 0, 1)).xyz);
                o.fade = saturate(1.0 - (fade_dist - 1.0) / (fade_max - 1.0));
                return o;
            }

            float4 frag(v2f i) : SV_Target
            {
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);

                float dist = f16tof32(i.packed & 0xFFFFu);
                float age = f16tof32((i.packed >> 16) & 0xFFFFu);

                float4 ramp = tex2D(_LifeRamp, float2(age, 0.5));
                float gate_a = ramp.a * i.fade * _Tint.a;
                clip(gate_a - _AlphaCutoff);

                float4 main = tex2D(_MainTex, i.uv);
                float4 color;
                color.rgb = main.rgb * ramp.rgb * _Tint.rgb;
                color.a   = main.a * gate_a;

                [branch]
                if (_DepthCueMode > 0)
                {
                    float f = saturate((dist - _DepthCueStart)
                                     / max(_DepthCueEnd - _DepthCueStart, 1e-3));
                    if (_DepthCueMode == 1) color.a *= 1.0 - f;
                    else color.rgb = lerp(color.rgb, _DepthCueColor.rgb, f);
                }

                clip(color.a - _AlphaCutoff);
                color.rgb *= color.a;
                return color;
            }
            ENDCG
        }
    }
}

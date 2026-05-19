// UNITY_SHADER_NO_UPGRADE
Shader "GekikaraStore/dev/Particler"
{
    Properties
    {
        [HideInInspector] shader_is_using_thry_editor("", Float) = 0
        [HideInInspector] shader_master_label("<b><i><color=#858585>T</color><color=#9D9D9D>y</color><color=#B5B5B5>p</color><color=#CECECE>o</color><color=#E6E6E6>g</color><color=#FFFFFF>r</color><color=#E6E6E6>a</color><color=#CECECE>p</color><color=#B5B5B5>h</color><color=#9D9D9D>y</color></i></b>", Float) = 0
        [ThryShaderOptimizerLockButton] _ShaderOptimizerEnabled ("", Int) = 0

        [HideInInspector] m_start_camera_setting ("Camera Settings", Float) = 0
            [Vector3] _CameraPosition ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _CameraRotation ("Rotation", Vector) = (0, 0, 0, 0)
            _CameraFOV ("FOV", Range(10, 120)) = 60.0
            _VRFOV ("VR FOV", Range(10, 120)) = 110.0
        [HideInInspector] m_end_camera_setting ("Camera Settings", Float) = 0

        [HideInInspector] m_start_root_setting ("Root Transforms", Float) = 0
            [HideInInspector] m_start_root0 ("Root 1", Float) = 0
                [Vector3] _RootPosition0 ("Position", Vector) = (0, 0, 0, 0)
                [Vector3] _RootRotation0 ("Rotation", Vector) = (0, 0, 0, 0)
                [Vector3] _RootScale0 ("Scale", Vector) = (1, 1, 1, 0)
                        [HideInInspector] m_end_root0 ("Root 1", Float) = 0
            [HideInInspector] m_start_root1 ("Root 2", Float) = 0
                [Vector3] _RootPosition1 ("Position", Vector) = (0, 0, 0, 0)
                [Vector3] _RootRotation1 ("Rotation", Vector) = (0, 0, 0, 0)
                [Vector3] _RootScale1 ("Scale", Vector) = (1, 1, 1, 0)
                        [HideInInspector] m_end_root1 ("Root 2", Float) = 0
            [HideInInspector] m_start_root2 ("Root 3", Float) = 0
                [Vector3] _RootPosition2 ("Position", Vector) = (0, 0, 0, 0)
                [Vector3] _RootRotation2 ("Rotation", Vector) = (0, 0, 0, 0)
                [Vector3] _RootScale2 ("Scale", Vector) = (1, 1, 1, 0)
                        [HideInInspector] m_end_root2 ("Root 3", Float) = 0
            [HideInInspector] m_start_root3 ("Root 4", Float) = 0
                [Vector3] _RootPosition3 ("Position", Vector) = (0, 0, 0, 0)
                [Vector3] _RootRotation3 ("Rotation", Vector) = (0, 0, 0, 0)
                [Vector3] _RootScale3 ("Scale", Vector) = (1, 1, 1, 0)
                        [HideInInspector] m_end_root3 ("Root 4", Float) = 0
            [HideInInspector] m_start_root4 ("Root 5", Float) = 0
                [Vector3] _RootPosition4 ("Position", Vector) = (0, 0, 0, 0)
                [Vector3] _RootRotation4 ("Rotation", Vector) = (0, 0, 0, 0)
                [Vector3] _RootScale4 ("Scale", Vector) = (1, 1, 1, 0)
                        [HideInInspector] m_end_root4 ("Root 5", Float) = 0
        [HideInInspector] m_end_root_setting ("Root Transforms", Float) = 0

        [HideInInspector][Toggle] _Particle0Use ("", Float) = 0
        [HideInInspector] m_start_particle ("Particle--{reference_property:_Particle0Use}", Float) = 0
            [Enum(Screen, 0, World, 1)] _Particle0Space ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _Particle0RootIndex ("Root", Int) = 0
            [StylizedLargeTexture] _Particle0MainTex ("Main Tex", 2D) = "white" {}

            [HideInInspector] m_start_particle_main ("Main", Float) = 0
                _Particle0MaxParticles ("Max Particles", Range(1, 65535)) = 1000
                _Particle0StartLifetime ("Start Lifetime", Float) = 5
                _Particle0StartSpeed ("Start Speed", Float) = 1
                [Toggle] _Particle03DStartSize ("3D Start Size", Int) = 0
                _Particle0StartSize ("Start Size --{condition_showS:(_Particle03DStartSize==0)}", Float) = 1
                [VectorLabel(X, Y)] _Particle0StartSize3D ("Start Size --{condition_showS:(_Particle03DStartSize==1)}", Vector) = (1, 1, 0, 0)
                [Toggle] _Particle03DStartRotation ("3D Start Rotation", Int) = 0
                _Particle0StartRotation ("Start Rotation --{condition_showS:(_Particle03DStartRotation==0)}", Float) = 0
                [Vector3] _Particle0StartRotation3D ("Start Rotation --{condition_showS:(_Particle03DStartRotation==1)}", Vector) = (0, 0, 0, 0)
                _Particle0FlipRotation ("Flip Rotation", Range(0, 1)) = 0
                _Particle0RandomSeed ("Random Seed", Int) = 12345
                [HDR] _Particle0StartColor ("Start Color", Color) = (1, 1, 1, 1)
                _Particle0GravityModifier ("Gravity Modifier", Float) = 0
                _Particle0SimulationSpeed ("Simulation Speed", Float) = 1
            [HideInInspector] m_end_particle_main ("Main", Float) = 0

            [HideInInspector] m_start_particle_shape ("Shape", Float) = 0
                [Enum(Sphere, 0, Cube, 1, Hemisphere, 2, Circle, 3, Cone, 4, Donut, 5)] _Particle0Distribution ("Shape", Int) = 0
                _Particle0RadiusThickness ("Radius Thickness --{condition_showS:(_Particle0Distribution!=1)}", Range(0, 1)) = 1
                _Particle0Arc ("Arc --{condition_showS:(_Particle0Distribution!=1)}", Range(0, 360)) = 360
                [Enum(Random, 0, Loop, 1, PingPong, 2, BurstSpread, 3)] _Particle0ArcMode ("Arc Mode --{condition_showS:(_Particle0Arc>0&&_Particle0Distribution!=1)}", Int) = 0
                _Particle0ArcSpeed ("Arc Speed --{condition_showS:(_Particle0Arc>0&&_Particle0ArcMode!=0&&_Particle0Distribution!=1)}", Float) = 0
                _Particle0ArcSpread ("Arc Spread --{condition_showS:(_Particle0Arc>0&&_Particle0Distribution!=1)}", Range(0, 1)) = 0
                _Particle0ConeAngle ("Cone Angle --{condition_showS:(_Particle0Distribution==4)}", Range(0, 90)) = 25
                _Particle0ConeLength ("Cone Length --{condition_showS:(_Particle0Distribution==4)}", Float) = 5
                _Particle0DonutRadius ("Donut Radius --{condition_showS:(_Particle0Distribution==5)}", Range(0, 1)) = 0.2
                [Vector3] _Particle0ShapePosition ("Shape Position", Vector) = (0, 0, 0, 0)
                [Vector3] _Particle0ShapeRotation ("Shape Rotation", Vector) = (0, 0, 0, 0)
                [Vector3] _Particle0ShapeScale ("Shape Scale", Vector) = (1, 1, 1, 0)
            [HideInInspector] m_end_particle_shape ("Shape", Float) = 0

            [HideInInspector] m_start_particle_velocity ("Velocity over Lifetime", Float) = 0
                [Vector3] _Particle0LinearVelocity ("Linear Velocity", Vector) = (0, 1, 0, 0)
                [Vector3] _Particle0OrbitalVelocity ("Orbital Velocity", Vector) = (0, 0, 0, 0)
                [Vector3] _Particle0OrbitalOffset ("Orbital Offset", Vector) = (0, 0, 0, 0)
                _Particle0RadialVelocity ("Radial Velocity", Float) = 0
                _Particle0SpeedModifier ("Speed Modifier", Float) = 1
            [HideInInspector] m_end_particle_velocity ("Velocity over Lifetime", Float) = 0

            [HideInInspector] m_start_particle_limit ("Limit Velocity over Lifetime", Float) = 0
                [Vector3] _Particle0SpeedLimit ("Speed Limit", Vector) = (0, 0, 0, 0)
                _Particle0Dampen ("Dampen", Range(0, 1)) = 0
                _Particle0Drag ("Drag", Range(0, 1)) = 0
                [Toggle] _Particle0MultiplyBySize ("Multiply by Size", Int) = 0
                [Toggle] _Particle0MultiplyByVelocity ("Multiply by Velocity", Int) = 0
            [HideInInspector] m_end_particle_limit ("Limit Velocity over Lifetime", Float) = 0

            [HideInInspector] m_start_particle_force ("Force over Lifetime", Float) = 0
                [Vector3] _Particle0Force ("Force", Vector) = (0, 0, 0, 0)
                [Toggle] _Particle0ForceRandomize ("Randomize", Int) = 0
            [HideInInspector] m_end_particle_force ("Force over Lifetime", Float) = 0

            [HideInInspector] m_start_particle_size_lt ("Size over Lifetime", Float) = 0
                [VectorLabel(Start, End)] _Particle0SizeOverLifetime ("Size", Vector) = (1, 1, 0, 0)
            [HideInInspector] m_end_particle_size_lt ("Size over Lifetime", Float) = 0

            [HideInInspector] m_start_particle_rotation_lt ("Rotation over Lifetime", Float) = 0
                [Vector3] _Particle0AngularVelocity ("Angular Velocity", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_end_particle_rotation_lt ("Rotation over Lifetime", Float) = 0

            [HideInInspector] m_start_particle_color_by_speed ("Color by Speed", Float) = 0
                [NonModifiableTextureData] _Particle0ColorBySpeedGradient ("Color Gradient", 2D) = "white" {}
                [VectorLabel(Min, Max)] _Particle0ColorBySpeedRange ("Speed Range", Vector) = (0, 1, 0, 0)
            [HideInInspector] m_end_particle_color_by_speed ("Color by Speed", Float) = 0

            [HideInInspector] m_start_particle_size_by_speed ("Size by Speed", Float) = 0
                [VectorLabel(X, Y)] _Particle0SizeBySpeed ("Size", Vector) = (1, 1, 0, 0)
                [VectorLabel(Min, Max)] _Particle0SizeBySpeedRange ("Speed Range", Vector) = (0, 1, 0, 0)
            [HideInInspector] m_end_particle_size_by_speed ("Size by Speed", Float) = 0

            [HideInInspector] m_start_particle_rotation_by_speed ("Rotation by Speed", Float) = 0
                [Vector3] _Particle0RotationBySpeed ("Angular Velocity", Vector) = (0, 0, 0, 0)
                [VectorLabel(Min, Max)] _Particle0RotationBySpeedRange ("Speed Range", Vector) = (0, 1, 0, 0)
            [HideInInspector] m_end_particle_rotation_by_speed ("Rotation by Speed", Float) = 0

            [HideInInspector] m_start_particle_noise ("Noise", Float) = 0
                _Particle0NoiseStrength ("Strength", Float) = 0
                _Particle0NoiseFrequency ("Frequency", Float) = 1
                _Particle0NoiseScrollSpeed ("Scroll Speed", Float) = 0
                [IntRange] _Particle0NoiseOctaves ("Octaves", Range(1, 4)) = 1
                _Particle0NoiseOctaveMultiplier ("Octave Multiplier --{condition_showS:(_Particle0NoiseOctaves>1)}", Range(0, 1)) = 0.5
                _Particle0NoiseOctaveScale ("Octave Scale --{condition_showS:(_Particle0NoiseOctaves>1)}", Float) = 2
                _Particle0NoisePositionAmount ("Position Amount", Range(0, 1)) = 0
                _Particle0NoiseRotationAmount ("Rotation Amount", Range(0, 1)) = 0
                _Particle0NoiseSizeAmount ("Size Amount", Range(0, 1)) = 0
            [HideInInspector] m_end_particle_noise ("Noise", Float) = 0

            [HideInInspector] m_start_particle_color_lt ("Color over Lifetime", Float) = 0
                [NonModifiableTextureData] _Particle0ColorGradient ("Color Gradient", 2D) = "white" {}
            [HideInInspector] m_end_particle_color_lt ("Color over Lifetime", Float) = 0
        [HideInInspector] m_end_particle ("", Float) = 0

        [HideInInspector] m_start_rendering_settings ("Rendering Settings", Float) = 0
            [HideInInspector] m_start_stencil_settings ("Stencil", Float) = 0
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
            Blend SrcAlpha One
            ZWrite Off
            ZTest LEqual
            Cull Off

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
            float  _VRFOV;

            float4 _RootPosition0;
            float4 _RootPosition1;
            float4 _RootPosition2;
            float4 _RootPosition3;
            float4 _RootPosition4;
            float4 _RootRotation0;
            float4 _RootRotation1;
            float4 _RootRotation2;
            float4 _RootRotation3;
            float4 _RootRotation4;
            float4 _RootScale0;
            float4 _RootScale1;
            float4 _RootScale2;
            float4 _RootScale3;
            float4 _RootScale4;

            #include "Include/Constants.hlsl"
            #include "Include/Core.hlsl"
            #include "Include/Noise.hlsl"

            struct ParticleLayer
            {
                int   use;
                int   space;          // 0=Screen, 1=World
                int   root_index;     // 0=None, 1-5=Root 1-5

                uint  flags;          // bit-packed flags
                int   max_particles;
                float lifetime;
                float start_speed;
                float2 start_size;
                float3 start_rotation;
                float flip_rotation;
                int   random_seed;
                float4 start_color;
                float gravity_modifier;
                float speed;          // simulation speed

                float radius_thickness;
                float arc;
                float arc_speed;
                float arc_spread;
                float cone_tan;
                float cone_length;
                float donut_radius;
                float3 shape_position;
                float3 shape_rotation;
                float3 shape_scale;

                float3 linear_velocity;
                float3 orbital;
                float3 offset;
                float  radial;
                float  speed_modifier;

                float3 speed_limit;
                float  dampen;
                float  drag;

                float3 force;

                float2 size_over_lifetime;

                float3 angular_velocity;

                float2 color_by_speed_range;

                float2 size_by_speed;
                float2 size_by_speed_range;

                float3 rotation_by_speed;
                float2 rotation_by_speed_range;

                float noise_strength;
                float noise_frequency;
                float noise_scroll_speed;
                float noise_octave_multiplier;
                float noise_octave_scale;
                float noise_position_amount;
                float noise_rotation_amount;
                float noise_size_amount;
            };

            #define PARTICLE_GET_DISTRIBUTION(f)         ((f) & 0x7u)
            #define PARTICLE_GET_ARC_MODE(f)             (((f) >> 3) & 0x3u)
            #define PARTICLE_GET_FORCE_RANDOMIZE(f)      ((f) & 0x020u)
            #define PARTICLE_GET_MULTIPLY_BY_SIZE(f)     ((f) & 0x040u)
            #define PARTICLE_GET_MULTIPLY_BY_VELOCITY(f) ((f) & 0x080u)
            #define PARTICLE_GET_NOISE_OCTAVES(f)        ((((f) >> 8) & 0x3u) + 1)
            #define PARTICLE_GET_3D_START_SIZE(f)        ((f) & 0x400u)
            #define PARTICLE_GET_3D_START_ROTATION(f)    ((f) & 0x800u)

            #define PARTICLE_PACK_FLAGS(dist, arc_mode, force_rand, mul_size, mul_vel, octaves, size3d, rot3d) \
                (((dist) & 0x7u) | (((arc_mode) & 0x3u) << 3) | \
                 (((force_rand) & 0x1u) << 5) | (((mul_size) & 0x1u) << 6) | (((mul_vel) & 0x1u) << 7) | \
                 ((((octaves) - 1) & 0x3u) << 8) | (((size3d) & 0x1u) << 10) | (((rot3d) & 0x1u) << 11))

            int    _Particle0Use;
            int    _Particle0Space;
            int    _Particle0RootIndex;
            sampler2D _Particle0MainTex;
            int    _Particle0Distribution;
            int    _Particle0ArcMode;
            int    _Particle0ForceRandomize;
            int    _Particle0MultiplyBySize;
            int    _Particle0MultiplyByVelocity;
            int    _Particle0NoiseOctaves;
            int    _Particle03DStartSize;
            int    _Particle03DStartRotation;
            int    _Particle0RandomSeed;
            int    _Particle0MaxParticles;
            float  _Particle0StartLifetime;
            float  _Particle0StartSpeed;
            float  _Particle0StartSize;
            float4 _Particle0StartSize3D;
            float  _Particle0StartRotation;
            float4 _Particle0StartRotation3D;
            float  _Particle0FlipRotation;
            float4 _Particle0StartColor;
            float  _Particle0GravityModifier;
            float  _Particle0SimulationSpeed;
            float  _Particle0RadiusThickness;
            float  _Particle0Arc;
            float  _Particle0ArcSpeed;
            float  _Particle0ArcSpread;
            float  _Particle0ConeAngle;
            float  _Particle0ConeLength;
            float  _Particle0DonutRadius;
            float4 _Particle0ShapePosition;
            float4 _Particle0ShapeRotation;
            float4 _Particle0ShapeScale;
            float4 _Particle0LinearVelocity;
            float4 _Particle0OrbitalVelocity;
            float4 _Particle0OrbitalOffset;
            float  _Particle0RadialVelocity;
            float  _Particle0SpeedModifier;
            float4 _Particle0SpeedLimit;
            float  _Particle0Dampen;
            float  _Particle0Drag;
            float4 _Particle0Force;
            float4 _Particle0SizeOverLifetime;
            float4 _Particle0AngularVelocity;
            float4 _Particle0ColorBySpeedRange;
            float4 _Particle0SizeBySpeed;
            float4 _Particle0SizeBySpeedRange;
            float4 _Particle0RotationBySpeed;
            float4 _Particle0RotationBySpeedRange;
            float  _Particle0NoiseStrength;
            float  _Particle0NoiseFrequency;
            float  _Particle0NoiseScrollSpeed;
            float  _Particle0NoiseOctaveMultiplier;
            float  _Particle0NoiseOctaveScale;
            float  _Particle0NoisePositionAmount;
            float  _Particle0NoiseRotationAmount;
            float  _Particle0NoiseSizeAmount;
            Texture2D    _Particle0ColorGradient;
            SamplerState sampler_Particle0ColorGradient;
            Texture2D    _Particle0ColorBySpeedGradient;
            SamplerState sampler_Particle0ColorBySpeedGradient;

            ParticleLayer load_particle_layer_0()
            {
                ParticleLayer layer = (ParticleLayer)0;
                layer.use        = _Particle0Use;
                layer.space      = _Particle0Space;
                layer.root_index = _Particle0RootIndex;
                layer.flags      = PARTICLE_PACK_FLAGS(_Particle0Distribution, _Particle0ArcMode,
                                                       _Particle0ForceRandomize, _Particle0MultiplyBySize, _Particle0MultiplyByVelocity,
                                                       _Particle0NoiseOctaves, _Particle03DStartSize, _Particle03DStartRotation);
                layer.max_particles    = _Particle0MaxParticles;
                layer.lifetime         = _Particle0StartLifetime;
                layer.start_speed      = _Particle0StartSpeed;
                layer.start_size       = _Particle03DStartSize ? _Particle0StartSize3D.xy : float2(_Particle0StartSize, _Particle0StartSize);
                layer.start_rotation   = _Particle03DStartRotation ? _Particle0StartRotation3D.xyz : float3(0, 0, _Particle0StartRotation);
                layer.flip_rotation    = _Particle0FlipRotation;
                layer.random_seed      = _Particle0RandomSeed;
                layer.start_color      = _Particle0StartColor;
                layer.gravity_modifier = _Particle0GravityModifier;
                layer.speed            = _Particle0SimulationSpeed;
                layer.radius_thickness = _Particle0RadiusThickness;
                layer.arc              = _Particle0Arc;
                layer.arc_speed        = _Particle0ArcSpeed;
                layer.arc_spread       = _Particle0ArcSpread;
                layer.cone_tan         = tan(_Particle0ConeAngle * DEG2_RAD);
                layer.cone_length      = _Particle0ConeLength;
                layer.donut_radius     = _Particle0DonutRadius;
                layer.shape_position   = _Particle0ShapePosition.xyz;
                layer.shape_rotation   = _Particle0ShapeRotation.xyz;
                layer.shape_scale      = _Particle0ShapeScale.xyz;
                layer.linear_velocity  = _Particle0LinearVelocity.xyz;
                layer.orbital          = _Particle0OrbitalVelocity.xyz;
                layer.offset           = _Particle0OrbitalOffset.xyz;
                layer.radial           = _Particle0RadialVelocity;
                layer.speed_modifier   = _Particle0SpeedModifier;
                layer.speed_limit      = _Particle0SpeedLimit.xyz;
                layer.dampen           = _Particle0Dampen;
                layer.drag             = _Particle0Drag;
                layer.force            = _Particle0Force.xyz;
                layer.size_over_lifetime    = _Particle0SizeOverLifetime.xy;
                layer.angular_velocity      = _Particle0AngularVelocity.xyz;
                layer.color_by_speed_range  = _Particle0ColorBySpeedRange.xy;
                layer.size_by_speed         = _Particle0SizeBySpeed.xy;
                layer.size_by_speed_range   = _Particle0SizeBySpeedRange.xy;
                layer.rotation_by_speed     = _Particle0RotationBySpeed.xyz;
                layer.rotation_by_speed_range = _Particle0RotationBySpeedRange.xy;
                layer.noise_strength        = _Particle0NoiseStrength;
                layer.noise_frequency       = _Particle0NoiseFrequency;
                layer.noise_scroll_speed    = _Particle0NoiseScrollSpeed;
                layer.noise_octave_multiplier = _Particle0NoiseOctaveMultiplier;
                layer.noise_octave_scale    = _Particle0NoiseOctaveScale;
                layer.noise_position_amount = _Particle0NoisePositionAmount;
                layer.noise_rotation_amount = _Particle0NoiseRotationAmount;
                layer.noise_size_amount     = _Particle0NoiseSizeAmount;
                return layer;
            }

            struct appdata_particle
            {
                float4 vertex : POSITION;    // xyz = random seed (baked in mesh)
                float2 uv     : TEXCOORD0;   // x = (particle_id + 0.5)/65536, y = unused
                float2 uv2    : TEXCOORD1;   // quad corner (0,0)-(1,1)
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            struct v2f
            {
                float4 vertex : SV_POSITION;
                float2 uv     : TEXCOORD0;
                nointerpolation uint2 packed : TEXCOORD1; // x: colorMul(16) + reserved | y: age(f16) + speed_t(f16)
                UNITY_VERTEX_OUTPUT_STEREO
            };

            #define PARTICLE_CULL_VERTEX(o) { o.vertex = float4(0,0,-1,1); o.uv = 0; o.packed = 0; return o; }

            // 8 deterministic floats from a 2D seed.
            void rand8(float2 seed, out float r0, out float r1, out float r2, out float r3,
                       out float r4, out float r5, out float r6, out float r7)
            {
                uint h = pcg_hash(asuint(seed.x) ^ (asuint(seed.y) * 747796405u));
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
            // Bit trick produces ~1.9e-13 (non-zero) at x=0; guard so spheres
            // distribution at radius_thickness=1 keeps the center particle at radius 0.
            inline float approx_cbrt(float x)
            {
                return (x < 1e-12) ? 0.0 : asfloat(asint(x) / 3 + 0x2A555556);
            }

            float compute_arc_theta(float r0, float arc_frac, int arc_mode, float arc_speed, float arc_spread,
                                    float time, int particle_id, int max_particles)
            {
                [branch]
                if (arc_mode == 0) // Random
                {
                    if (arc_spread > 0.0001)
                    {
                        float num_positions = max(1.0, floor(1.0 / arc_spread));
                        float pos_idx = floor(r0 * num_positions);
                        return (pos_idx / num_positions) * TWO_PI * arc_frac;
                    }
                    return r0 * TWO_PI * arc_frac;
                }
                else if (arc_mode == 1) // Loop
                {
                    float loop_t = frac(time * arc_speed);
                    return loop_t * TWO_PI * arc_frac;
                }
                else if (arc_mode == 2) // PingPong
                {
                    float pp_t = abs(frac(time * arc_speed * 0.5) * 2.0 - 1.0);
                    return pp_t * TWO_PI * arc_frac;
                }
                else // BurstSpread (3)
                {
                    float spread_t = (float)particle_id / max((float)max_particles, 1.0);
                    return spread_t * TWO_PI * arc_frac;
                }
            }

            void distribution_position(float r0, float r1, float r2, float t, int distribution,
                                       float radius_thickness, float arc, int arc_mode, float arc_speed, float arc_spread,
                                       float cone_tan, float cone_length, float donut_radius,
                                       int particle_id, int max_particles,
                                       out float3 out_pos)
            {
                float3 base_pos;
                float arc_frac = (arc > 0.0001) ? (arc * 0.002777778) : 1.0;  // 1/360
                float theta = compute_arc_theta(r0, arc_frac, arc_mode, arc_speed, arc_spread, t, particle_id, max_particles);

                [branch]
                if (distribution == 0)  // Sphere
                {
                    float u = r1 * 2.0 - 1.0;
                    float s_th, c_th;
                    sincos(theta, s_th, c_th);
                    float su = sqrt(1.0 - u * u);
                    float radius = lerp(1.0, approx_cbrt(r2), radius_thickness);
                    base_pos = float3(su * c_th, u, su * s_th) * radius;
                }
                else if (distribution == 1)  // Cube
                {
                    base_pos = float3(r0, r1, r2) * 2.0 - 1.0;
                }
                else if (distribution == 2)  // Hemisphere
                {
                    float u = r1;
                    float s_th, c_th;
                    sincos(theta, s_th, c_th);
                    float su = sqrt(1.0 - u * u);
                    float radius = lerp(1.0, approx_cbrt(r2), radius_thickness);
                    base_pos = float3(su * c_th, u, su * s_th) * radius;
                }
                else if (distribution == 3)  // Circle
                {
                    float s_th, c_th;
                    sincos(theta, s_th, c_th);
                    float radius = lerp(1.0, sqrt(r1), radius_thickness);
                    base_pos = float3(c_th * radius, 0.0, s_th * radius);
                }
                else if (distribution == 4)  // Cone
                {
                    float h = r1;
                    float s_th, c_th;
                    sincos(theta, s_th, c_th);
                    float cone_r = cone_tan * h * cone_length;
                    cone_r *= lerp(1.0, sqrt(r2), radius_thickness);
                    base_pos = float3(c_th * cone_r, h * cone_length, s_th * cone_r);
                }
                else // Donut (5)
                {
                    float phi = r1 * TWO_PI;
                    float s_th, c_th, s_ph, c_ph;
                    sincos(theta, s_th, c_th);
                    sincos(phi, s_ph, c_ph);
                    float tube_r = donut_radius * lerp(1.0, sqrt(r2), radius_thickness);
                    float x = (1.0 + tube_r * c_ph) * c_th;
                    float y = tube_r * s_ph;
                    float z = (1.0 + tube_r * c_ph) * s_th;
                    base_pos = float3(x, y, z);
                }
                out_pos = base_pos;
            }

            // Continuous loop model: each cycle re-spawns from a hashed offset and fades in/out.
            void rise_effect(float r3, float r4, float t, float lifetime, float3 direction,
                             out float3 out_offset, out float out_color_mul, out float out_size, out float out_age)
            {
                float phase = t / lifetime + r4;
                float cycle_num = floor(phase);
                float age = frac(phase);

                uint cycle_hash = pcg_hash(asuint(cycle_num) ^ asuint(r4 * 1000.0));
                float3 spawn_offset = float3(
                    (cycle_hash & 0xFFu) / 255.0 - 0.5,
                    ((cycle_hash >> 8) & 0xFFu) / 255.0 - 0.5,
                    ((cycle_hash >> 16) & 0xFFu) / 255.0 - 0.5
                ) * 0.3;

                out_offset = spawn_offset + age * direction * 0.3;

                float fade_in = saturate(age * 5.0);
                float fade_out = saturate((1.0 - age) * 5.0);
                out_color_mul = fade_in * fade_out;

                out_size = 2.0 + sin(r3 * TWO_PI + t * 0.3 * (1.0 + r3));
                out_age = age;
            }

            float3 apply_orbital_velocity(float3 pos, float3 orbital, float3 offset, float age)
            {
                float3 angles = orbital * DEG2_RAD * age;
                float3 relative = pos - offset;
                return mul(rotation_matrix(angles), relative) + offset;
            }

            float3 apply_radial_velocity(float3 pos, float radial, float age)
            {
                float len = length(pos);
                if (len < 0.0001) return pos;
                float3 dir = pos / len;
                return pos + dir * radial * age;
            }

            float3 apply_velocity_limit(float3 velocity, float3 limit, float dampen, float drag, float age,
                                        bool multiply_by_size, float particle_size,
                                        bool multiply_by_velocity)
            {
                float adjusted_dampen = dampen;
                adjusted_dampen *= lerp(1.0, particle_size, (float)multiply_by_size);
                adjusted_dampen *= lerp(1.0, length(velocity), (float)multiply_by_velocity);

                // exp2 via SFU (fast); INV_LN2 converts exp(-x) to exp2(-x*INV_LN2)
                velocity *= exp2(-adjusted_dampen * age * INV_LN2);
                velocity *= 1.0 / (1.0 + drag * age);

                // Per-axis limit (branchless). Uses abs(limit) so a negative
                // value still bounds the axis instead of silently disabling it.
                // limit_active treats |limit| < EPSILON as "off".
                float3 limit_abs = abs(limit);
                float3 limit_active = step(EPSILON, limit_abs);
                float3 clamped = clamp(velocity, -limit_abs, limit_abs);
                velocity = lerp(velocity, clamped, limit_active);

                return velocity;
            }

            float3 apply_particle_noise_position(float3 pos, float3 seed, float time,
                                                  float strength, float freq, float scroll,
                                                  int octaves, float octave_mult, float octave_scale)
            {
                float3 noise_input = pos * freq + seed;
                noise_input.z += time * scroll;
                float3 noise_offset;
                [branch]
                if (octaves > 1)
                    noise_offset = fbm3d_vec3(noise_input, octaves, octave_mult, octave_scale);
                else
                    noise_offset = simplex3d_vec3(noise_input);
                return pos + noise_offset * strength;
            }

            float3 apply_particle_noise_rotation(float3 seed, float time,
                                                  float strength, float freq, float scroll)
            {
                if (abs(strength) < 0.0001)
                    return float3(0, 0, 0);
                return simplex3d_vec3(float3(seed.xy * freq, time * scroll + 300.0)) * strength * DEG2_RAD;
            }

            float apply_particle_noise_size(float3 seed, float time,
                                             float strength, float freq, float scroll)
            {
                if (abs(strength) < 0.0001)
                    return 1.0;
                float t = time * scroll;
                float noise_size = simplex3d(float3(seed.xy * freq, t + 600.0));
                return 1.0 + noise_size * strength;
            }

            float3 apply_force_randomize(float3 force, float3 seed, float time, float randomize)
            {
                return force + simplex3d_vec3(float3(seed.xy, time * 2.0)) * randomize;
            }

            float3 billboard_vertex(float3 center, float3 right, float3 up, float2 quad_size,
                                    float3 rotation, bool has_rot, float2 corner)
            {
                [branch]
                if (has_rot)
                {
                    [branch]
                    if (rotation.x == 0 && rotation.y == 0)
                    {
                        // Z-axis only fast path
                        float s, c;
                        sincos(rotation.z, s, c);
                        float3 r0 = right * c + up * s;
                        up = up * c - right * s;
                        right = r0;
                    }
                    else
                    {
                        float3x3 rot = rotation_matrix(rotation);
                        right = mul(rot, right);
                        up = mul(rot, up);
                    }
                }
                right *= quad_size.x;
                up    *= quad_size.y;

                float2 offset = corner * 2.0 - 1.0;
                return center + right * offset.x + up * offset.y;
            }

            v2f vert(appdata_particle v)
            {
                UNITY_SETUP_INSTANCE_ID(v);

                v2f o;
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
                o.vertex = float4(0, 0, -1, 1);
                o.uv     = 0;
                o.packed = 0;

                ParticleLayer p = load_particle_layer_0();

                if (p.use < 0.5)
                    PARTICLE_CULL_VERTEX(o);

                // Mesh layout: vertex.xyz = seed; uv.x = (p+0.5)/65536
                int particle_id = (int)(v.uv.x * 65536.0);

                if (particle_id >= p.max_particles)
                    PARTICLE_CULL_VERTEX(o);

                float3 rnd_seed = v.vertex.xyz;
                float2 corner   = v.uv2;

                uint flags = p.flags;
                int  distribution         = PARTICLE_GET_DISTRIBUTION(flags);
                int  arc_mode             = PARTICLE_GET_ARC_MODE(flags);
                bool force_randomize      = PARTICLE_GET_FORCE_RANDOMIZE(flags);
                bool multiply_by_size     = PARTICLE_GET_MULTIPLY_BY_SIZE(flags);
                bool multiply_by_velocity = PARTICLE_GET_MULTIPLY_BY_VELOCITY(flags);
                int  noise_octaves        = PARTICLE_GET_NOISE_OCTAVES(flags);

                float3   cam_pos      = apply_vr_eye_offset(_CameraPosition.xyz * CM_TO_METER_SCALE);
                float3x3 cam_rot_inv  = transpose(rotation_matrix(_CameraRotation.xyz * DEG2_RAD));
                float    fov          = is_vr() ? _VRFOV : _CameraFOV;
                float    tan_half_fov = tan(fov * DEG2_RAD * 0.5);
                float    aspect       = get_screen_aspect();

                bool   is_screen = (p.space == 0);
                float3 bb_right  = is_screen ? cam_rot_inv._m00_m01_m02 : UNITY_MATRIX_V._m00_m01_m02;
                float3 bb_up     = is_screen ? cam_rot_inv._m10_m11_m12 : UNITY_MATRIX_V._m10_m11_m12;

                float t = _Time.y * p.speed;
                bool has_spin  = any(p.angular_velocity.xyz != 0) || any(abs(p.start_rotation) > 0.0001);
                bool has_noise = p.noise_strength > 0.0001;

                float seed_offset = (float)p.random_seed * 0.001;
                float2 seed = float2(rnd_seed.x * 1000.0 + seed_offset,
                                     rnd_seed.y * 1000.0 + particle_id * 0.001 + seed_offset);
                float r0, r1, r2, r3, r4, r5, r6, r7;
                rand8(seed, r0, r1, r2, r3, r4, r5, r6, r7);

                float rotation_sign = (r7 < p.flip_rotation) ? -1.0 : 1.0;

                float3 pos;
                distribution_position(r0, r1, r2, t, distribution, p.radius_thickness,
                                      p.arc, arc_mode, p.arc_speed, p.arc_spread,
                                      p.cone_tan, p.cone_length, p.donut_radius,
                                      particle_id, p.max_particles, pos);

                pos *= p.shape_scale;
                [branch]
                if (any(p.shape_rotation != 0))
                {
                    float3 shape_angles = p.shape_rotation * DEG2_RAD;
                    pos = mul(rotation_matrix(shape_angles), pos);
                }
                pos += p.shape_position;

                float3 rise_off;
                float color_mul, psize, p_age;
                rise_effect(r3, r4, t, p.lifetime, p.linear_velocity,
                            rise_off, color_mul, psize, p_age);

                rise_off *= p.start_speed;
                pos += rise_off;

                if (any(p.orbital != 0))
                    pos = apply_orbital_velocity(pos, p.orbital, p.offset, p_age);

                if (abs(p.radial) > 0.0001)
                    pos = apply_radial_velocity(pos, p.radial, p_age);

                float age_time = p_age * p.lifetime;

                float3 applied_force = p.force;
                if (force_randomize)
                    applied_force = apply_force_randomize(applied_force, rnd_seed, t, 1.0);

                float age_time_sq = age_time * age_time;
                float3 force_offset = applied_force * (age_time_sq * 0.5);

                // Y-down gravity (HALF_GRAVITY already factors the 0.5 in s = 0.5gt²).
                force_offset.y -= p.gravity_modifier * HALF_GRAVITY * age_time_sq;

                float avg_size = (p.start_size.x + p.start_size.y) * 0.5;
                force_offset = apply_velocity_limit(force_offset, p.speed_limit, p.dampen, p.drag, p_age,
                                                    multiply_by_size, avg_size, multiply_by_velocity);
                pos += force_offset;

                pos *= p.speed_modifier;

                [branch]
                if (has_noise && p.noise_position_amount > 0.0001)
                {
                    pos = apply_particle_noise_position(pos, rnd_seed, t,
                        p.noise_strength * p.noise_position_amount, p.noise_frequency, p.noise_scroll_speed,
                        noise_octaves, p.noise_octave_multiplier, p.noise_octave_scale);
                }

                float2 final_size = p.start_size * p.size_over_lifetime;

                [branch]
                if (has_noise && p.noise_size_amount > 0.0001)
                {
                    float size_noise = apply_particle_noise_size(rnd_seed, t,
                        p.noise_strength * p.noise_size_amount, p.noise_frequency, p.noise_scroll_speed);
                    final_size *= size_noise;
                }
                final_size *= psize;

                // rise_off is already pre-multiplied by start_speed above; do NOT re-apply.
                float current_speed = length(rise_off + force_offset);

                {
                    float range_active = step(p.size_by_speed_range.x + 0.0001, p.size_by_speed_range.y);
                    float speed_t = saturate((current_speed - p.size_by_speed_range.x) /
                                              max(p.size_by_speed_range.y - p.size_by_speed_range.x, 0.001));
                    final_size *= lerp(float2(1, 1), p.size_by_speed, speed_t * range_active);
                }

                float3 world_center = is_screen
                    ? pos
                    : mul(unity_ObjectToWorld, float4(pos, 1.0)).xyz;
                float2 quad_size = 0.01 * final_size;

                float3x3 root_mat; float3 root_pos;
                GET_ROOT_TRANSFORM(p.root_index, root_mat, root_pos)
                world_center = apply_root_transform(world_center, p.root_index, root_mat, root_pos);

                float cull_size = max(quad_size.x, quad_size.y) * 2.0;
                bool culled = is_screen
                    ? frustum_cull_screen(world_center, cull_size, cam_pos, cam_rot_inv, tan_half_fov, aspect)
                    : frustum_cull_world(world_center, cull_size);
                if (culled)
                    PARTICLE_CULL_VERTEX(o);

                float3 spin_dir = float3(r5, r6, r7) - 0.5;
                spin_dir *= rotation_sign;
                float3 initial_rot = p.start_rotation * DEG2_RAD;
                float3 spin = initial_rot + spin_dir * t * p.angular_velocity;

                {
                    float range_active = step(p.rotation_by_speed_range.x + 0.0001, p.rotation_by_speed_range.y);
                    float speed_t = saturate((current_speed - p.rotation_by_speed_range.x) /
                                              max(p.rotation_by_speed_range.y - p.rotation_by_speed_range.x, 0.001));
                    spin += p.rotation_by_speed * DEG2_RAD * speed_t * range_active * p_age;
                    has_spin = has_spin || (range_active > 0.5);
                }

                [branch]
                if (has_noise && p.noise_rotation_amount > 0.0001)
                {
                    float3 noise_rot = apply_particle_noise_rotation(rnd_seed, t,
                        p.noise_strength * p.noise_rotation_amount * 45.0, p.noise_frequency, p.noise_scroll_speed);
                    spin += noise_rot;
                    has_spin = true;
                }

                float3 world_pos = billboard_vertex(world_center, bb_right, bb_up, quad_size, spin, has_spin, corner);

                o.vertex = is_screen
                    ? project_custom_camera(world_pos, cam_pos, cam_rot_inv, tan_half_fov, aspect)
                    : project_world_space(world_pos);

                o.uv = corner;

                // packed.x = colorMul(16) | reserved(16);  packed.y = age(f16) | speed_t(f16)
                float color_range_active = step(p.color_by_speed_range.x + 0.0001, p.color_by_speed_range.y);
                float color_speed_t = saturate((current_speed - p.color_by_speed_range.x) /
                                                max(p.color_by_speed_range.y - p.color_by_speed_range.x, 0.001)) * color_range_active;

                uint colorMul_bits = ((uint)(saturate(color_mul) * 65535.0)) & 0xFFFFu;
                o.packed.x = colorMul_bits;
                o.packed.y = f32tof16(p_age) | (f32tof16(color_speed_t) << 16);

                return o;
            }

            half4 frag(v2f i) : SV_Target
            {
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);

                float2 uv = i.uv;
                uint colorMul_bits = i.packed.x & 0xFFFFu;
                half colorMul    = (half)colorMul_bits * (half)(1.0 / 65535.0);
                half p_age       = (half)f16tof32(i.packed.y & 0xFFFFu);
                half speed_t     = (half)f16tof32(i.packed.y >> 16);

                float2 age_uv   = float2(p_age, 0.5);
                float2 speed_uv = float2(speed_t, 0.5);

                half4 tex                 = tex2D(_Particle0MainTex, uv);
                half4 start_color         = _Particle0StartColor;
                half4 color_over_lifetime = _Particle0ColorGradient.Sample(sampler_Particle0ColorGradient, age_uv);
                half4 color_by_speed      = _Particle0ColorBySpeedGradient.Sample(sampler_Particle0ColorBySpeedGradient, speed_uv);

                half4 color = tex * start_color * color_over_lifetime * color_by_speed;
                color.rgb *= colorMul;
                color.a   *= colorMul;

                return color;
            }
            ENDCG
        }
    }
}

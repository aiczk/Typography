// UNITY_SHADER_NO_UPGRADE
Shader "GekikaraStore/dev/Typography"
{
    Properties
    {
        [HideInInspector] shader_is_using_thry_editor("", Float) = 0
        [HideInInspector] shader_master_label("<b><i><color=#858585>T</color><color=#9D9D9D>y</color><color=#B5B5B5>p</color><color=#CECECE>o</color><color=#E6E6E6>g</color><color=#FFFFFF>r</color><color=#E6E6E6>a</color><color=#CECECE>p</color><color=#B5B5B5>h</color><color=#9D9D9D>y</color></i></b>", Float) = 0
        [ThryShaderOptimizerLockButton] _ShaderOptimizerEnabled ("", Int) = 0
        [HideInInspector] m_start_camera_setting ("Camera Settings--{button_help:{action:{type:URL,data:https://typography.aiczk.com/common/camera-settings/}}}", Float) = 0
            [Vector3] _CameraPosition ("Position", Vector) = (0, 0, -50, 0)
            [Vector3] _CameraRotation ("Rotation", Vector) = (0, 0, 0, 0)
            _CameraFOV ("FOV", Range(10, 120)) = 60.0
            _VRScreenDistance ("VR Screen Distance", Range(0.5, 5)) = 1.2
        [HideInInspector] m_end_camera_setting ("Camera Settings", Float) = 0

        [HideInInspector] m_start_root_setting ("Root Transforms--{button_help:{action:{type:URL,data:https://typography.aiczk.com/common/root-transforms/}}}", Float) = 0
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

        [TypographyFonts] _Fonts ("Fonts", Int) = 0

        // <<< AUTOGEN_LAYERS_BEGIN >>>
        //ifex isNotAnimated(_Use0) && _Use0 == 0
        [HideInInspector][ToggleUI] _Use0 ("", Float) = 0
        [HideInInspector] m_start_text_pass0 (" --{reference_property:_Use0,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace0 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex0 ("Root", Int) = 0
            [TypographyText] _TextInput0 ("Text", Int) = 0
            [HDR] _TextColor0 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode0 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment0 ("Alignment", Int) = 0
            [Vector3] _Position0 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation0 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale0 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot0 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator0 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter0 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode0 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection0 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy0 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin0 ("Transform Origin", Int) = 0
                    _WindowHide0 ("Hide Count --{condition_showS:(_TypewriterMode0==1)}", Int) = 0
                    _WindowVisible0 ("Visible Count --{condition_showS:(_TypewriterMode0==1)}", Int) = 0
                    _WindowAnimating0 ("Animating Count --{condition_showS:(_TypewriterMode0==1)}", Int) = 0
                    _TypewriterSmoothness0 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering0 ("Centering", Int) = 0
                    _TypewriterCenterSmooth0 ("Centering Smooth --{condition_showS:(_TypewriterCentering0==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in0 ("In", Float) = 0
                        _InProgress0 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition0 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation0 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale0 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in0 ("In", Float) = 0

                    [HideInInspector] m_start_out0 ("Out", Float) = 0
                        _OutProgress0 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition0 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation0 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale0 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out0 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter0 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing0 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor0 ("Anchor", Int) = 0
                   _Spacing0 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing0 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter0 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection0 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy0 ("Group By", Int) = 0
                    _ScatterProgress0 ("Progress", Range(0, 1)) = 0
                    _ScatterFade0 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance0 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation0 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale0 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter0 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator0 ("Animator", Float) = 0

            [HideInInspector] m_start_effect0 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater0 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo0 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount0 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle0 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot0 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor0 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute0 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition0 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation0 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale0 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute0 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental0 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition0 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation0 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale0 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental0 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater0 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path0 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX0 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX0_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX0_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY0 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY0_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY0_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ0 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ0_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ0_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity0 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset0 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed0 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation0 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path0 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew0 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew0 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew0 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape0 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode0 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize0 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset0 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed0 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation0 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding0 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape0 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake0 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy0 ("Group By", Int) = 0
                    _ShakeIntensity0 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency0 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake0 ("Shake", Float) = 0

                [HideInInspector] m_start_outline0 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode0 ("Mode", Int) = 0
                    _OutlineWidth0 ("Width", Range(0, 1)) = 0
                    _OutlineRound0 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor0 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline0 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow0 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity0 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset0 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness0 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor0 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow0 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise0 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode0 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves0 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity0 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale0 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed0 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor0 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise0 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect0 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass0 ("", Float) = 0
        [HideInInspector] _LayerTotals0 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel0 ("Text 0", Int) = 0
        //endex

        //ifex isNotAnimated(_Use1) && _Use1 == 0
        [HideInInspector][ToggleUI] _Use1 ("", Float) = 0
        [HideInInspector] m_start_text_pass1 (" --{reference_property:_Use1,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace1 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex1 ("Root", Int) = 0
            [TypographyText] _TextInput1 ("Text", Int) = 0
            [HDR] _TextColor1 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode1 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment1 ("Alignment", Int) = 0
            [Vector3] _Position1 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation1 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale1 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot1 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator1 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter1 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode1 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection1 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy1 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin1 ("Transform Origin", Int) = 0
                    _WindowHide1 ("Hide Count --{condition_showS:(_TypewriterMode1==1)}", Int) = 0
                    _WindowVisible1 ("Visible Count --{condition_showS:(_TypewriterMode1==1)}", Int) = 0
                    _WindowAnimating1 ("Animating Count --{condition_showS:(_TypewriterMode1==1)}", Int) = 0
                    _TypewriterSmoothness1 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering1 ("Centering", Int) = 0
                    _TypewriterCenterSmooth1 ("Centering Smooth --{condition_showS:(_TypewriterCentering1==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in1 ("In", Float) = 0
                        _InProgress1 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition1 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation1 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale1 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in1 ("In", Float) = 0

                    [HideInInspector] m_start_out1 ("Out", Float) = 0
                        _OutProgress1 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition1 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation1 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale1 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out1 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter1 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing1 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor1 ("Anchor", Int) = 0
                   _Spacing1 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing1 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter1 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection1 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy1 ("Group By", Int) = 0
                    _ScatterProgress1 ("Progress", Range(0, 1)) = 0
                    _ScatterFade1 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance1 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation1 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale1 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter1 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator1 ("Animator", Float) = 0

            [HideInInspector] m_start_effect1 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater1 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo1 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount1 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle1 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot1 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor1 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute1 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition1 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation1 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale1 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute1 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental1 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition1 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation1 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale1 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental1 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater1 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path1 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX1 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX1_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX1_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY1 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY1_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY1_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ1 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ1_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ1_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity1 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset1 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed1 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation1 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path1 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew1 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew1 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew1 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape1 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode1 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize1 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset1 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed1 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation1 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding1 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape1 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake1 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy1 ("Group By", Int) = 0
                    _ShakeIntensity1 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency1 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake1 ("Shake", Float) = 0

                [HideInInspector] m_start_outline1 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode1 ("Mode", Int) = 0
                    _OutlineWidth1 ("Width", Range(0, 1)) = 0
                    _OutlineRound1 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor1 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline1 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow1 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity1 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset1 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness1 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor1 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow1 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise1 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode1 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves1 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity1 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale1 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed1 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor1 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise1 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect1 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass1 ("", Float) = 0
        [HideInInspector] _LayerTotals1 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel1 ("Text 1", Int) = 0
        //endex

        //ifex isNotAnimated(_Use2) && _Use2 == 0
        [HideInInspector][ToggleUI] _Use2 ("", Float) = 0
        [HideInInspector] m_start_text_pass2 (" --{reference_property:_Use2,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace2 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex2 ("Root", Int) = 0
            [TypographyText] _TextInput2 ("Text", Int) = 0
            [HDR] _TextColor2 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode2 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment2 ("Alignment", Int) = 0
            [Vector3] _Position2 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation2 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale2 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot2 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator2 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter2 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode2 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection2 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy2 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin2 ("Transform Origin", Int) = 0
                    _WindowHide2 ("Hide Count --{condition_showS:(_TypewriterMode2==1)}", Int) = 0
                    _WindowVisible2 ("Visible Count --{condition_showS:(_TypewriterMode2==1)}", Int) = 0
                    _WindowAnimating2 ("Animating Count --{condition_showS:(_TypewriterMode2==1)}", Int) = 0
                    _TypewriterSmoothness2 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering2 ("Centering", Int) = 0
                    _TypewriterCenterSmooth2 ("Centering Smooth --{condition_showS:(_TypewriterCentering2==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in2 ("In", Float) = 0
                        _InProgress2 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition2 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation2 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale2 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in2 ("In", Float) = 0

                    [HideInInspector] m_start_out2 ("Out", Float) = 0
                        _OutProgress2 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition2 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation2 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale2 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out2 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter2 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing2 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor2 ("Anchor", Int) = 0
                   _Spacing2 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing2 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter2 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection2 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy2 ("Group By", Int) = 0
                    _ScatterProgress2 ("Progress", Range(0, 1)) = 0
                    _ScatterFade2 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance2 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation2 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale2 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter2 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator2 ("Animator", Float) = 0

            [HideInInspector] m_start_effect2 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater2 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo2 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount2 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle2 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot2 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor2 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute2 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition2 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation2 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale2 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute2 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental2 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition2 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation2 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale2 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental2 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater2 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path2 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX2 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX2_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX2_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY2 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY2_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY2_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ2 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ2_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ2_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity2 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset2 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed2 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation2 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path2 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew2 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew2 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew2 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape2 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode2 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize2 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset2 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed2 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation2 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding2 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape2 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake2 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy2 ("Group By", Int) = 0
                    _ShakeIntensity2 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency2 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake2 ("Shake", Float) = 0

                [HideInInspector] m_start_outline2 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode2 ("Mode", Int) = 0
                    _OutlineWidth2 ("Width", Range(0, 1)) = 0
                    _OutlineRound2 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor2 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline2 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow2 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity2 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset2 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness2 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor2 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow2 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise2 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode2 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves2 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity2 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale2 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed2 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor2 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise2 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect2 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass2 ("", Float) = 0
        [HideInInspector] _LayerTotals2 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel2 ("Text 2", Int) = 0
        //endex

        //ifex isNotAnimated(_Use3) && _Use3 == 0
        [HideInInspector][ToggleUI] _Use3 ("", Float) = 0
        [HideInInspector] m_start_text_pass3 (" --{reference_property:_Use3,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace3 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex3 ("Root", Int) = 0
            [TypographyText] _TextInput3 ("Text", Int) = 0
            [HDR] _TextColor3 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode3 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment3 ("Alignment", Int) = 0
            [Vector3] _Position3 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation3 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale3 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot3 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator3 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter3 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode3 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection3 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy3 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin3 ("Transform Origin", Int) = 0
                    _WindowHide3 ("Hide Count --{condition_showS:(_TypewriterMode3==1)}", Int) = 0
                    _WindowVisible3 ("Visible Count --{condition_showS:(_TypewriterMode3==1)}", Int) = 0
                    _WindowAnimating3 ("Animating Count --{condition_showS:(_TypewriterMode3==1)}", Int) = 0
                    _TypewriterSmoothness3 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering3 ("Centering", Int) = 0
                    _TypewriterCenterSmooth3 ("Centering Smooth --{condition_showS:(_TypewriterCentering3==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in3 ("In", Float) = 0
                        _InProgress3 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition3 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation3 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale3 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in3 ("In", Float) = 0

                    [HideInInspector] m_start_out3 ("Out", Float) = 0
                        _OutProgress3 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition3 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation3 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale3 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out3 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter3 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing3 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor3 ("Anchor", Int) = 0
                   _Spacing3 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing3 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter3 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection3 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy3 ("Group By", Int) = 0
                    _ScatterProgress3 ("Progress", Range(0, 1)) = 0
                    _ScatterFade3 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance3 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation3 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale3 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter3 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator3 ("Animator", Float) = 0

            [HideInInspector] m_start_effect3 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater3 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo3 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount3 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle3 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot3 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor3 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute3 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition3 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation3 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale3 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute3 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental3 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition3 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation3 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale3 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental3 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater3 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path3 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX3 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX3_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX3_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY3 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY3_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY3_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ3 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ3_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ3_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity3 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset3 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed3 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation3 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path3 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew3 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew3 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew3 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape3 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode3 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize3 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset3 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed3 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation3 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding3 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape3 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake3 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy3 ("Group By", Int) = 0
                    _ShakeIntensity3 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency3 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake3 ("Shake", Float) = 0

                [HideInInspector] m_start_outline3 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode3 ("Mode", Int) = 0
                    _OutlineWidth3 ("Width", Range(0, 1)) = 0
                    _OutlineRound3 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor3 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline3 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow3 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity3 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset3 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness3 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor3 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow3 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise3 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode3 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves3 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity3 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale3 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed3 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor3 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise3 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect3 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass3 ("", Float) = 0
        [HideInInspector] _LayerTotals3 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel3 ("Text 3", Int) = 0
        //endex

        //ifex isNotAnimated(_Use4) && _Use4 == 0
        [HideInInspector][ToggleUI] _Use4 ("", Float) = 0
        [HideInInspector] m_start_text_pass4 (" --{reference_property:_Use4,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace4 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex4 ("Root", Int) = 0
            [TypographyText] _TextInput4 ("Text", Int) = 0
            [HDR] _TextColor4 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode4 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment4 ("Alignment", Int) = 0
            [Vector3] _Position4 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation4 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale4 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot4 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator4 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter4 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode4 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection4 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy4 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin4 ("Transform Origin", Int) = 0
                    _WindowHide4 ("Hide Count --{condition_showS:(_TypewriterMode4==1)}", Int) = 0
                    _WindowVisible4 ("Visible Count --{condition_showS:(_TypewriterMode4==1)}", Int) = 0
                    _WindowAnimating4 ("Animating Count --{condition_showS:(_TypewriterMode4==1)}", Int) = 0
                    _TypewriterSmoothness4 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering4 ("Centering", Int) = 0
                    _TypewriterCenterSmooth4 ("Centering Smooth --{condition_showS:(_TypewriterCentering4==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in4 ("In", Float) = 0
                        _InProgress4 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition4 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation4 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale4 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in4 ("In", Float) = 0

                    [HideInInspector] m_start_out4 ("Out", Float) = 0
                        _OutProgress4 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition4 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation4 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale4 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out4 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter4 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing4 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor4 ("Anchor", Int) = 0
                   _Spacing4 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing4 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter4 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection4 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy4 ("Group By", Int) = 0
                    _ScatterProgress4 ("Progress", Range(0, 1)) = 0
                    _ScatterFade4 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance4 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation4 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale4 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter4 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator4 ("Animator", Float) = 0

            [HideInInspector] m_start_effect4 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater4 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo4 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount4 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle4 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot4 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor4 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute4 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition4 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation4 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale4 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute4 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental4 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition4 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation4 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale4 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental4 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater4 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path4 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX4 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX4_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX4_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY4 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY4_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY4_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ4 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ4_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ4_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity4 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset4 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed4 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation4 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path4 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew4 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew4 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew4 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape4 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode4 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize4 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset4 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed4 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation4 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding4 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape4 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake4 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy4 ("Group By", Int) = 0
                    _ShakeIntensity4 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency4 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake4 ("Shake", Float) = 0

                [HideInInspector] m_start_outline4 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode4 ("Mode", Int) = 0
                    _OutlineWidth4 ("Width", Range(0, 1)) = 0
                    _OutlineRound4 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor4 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline4 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow4 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity4 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset4 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness4 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor4 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow4 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise4 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode4 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves4 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity4 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale4 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed4 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor4 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise4 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect4 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass4 ("", Float) = 0
        [HideInInspector] _LayerTotals4 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel4 ("Text 4", Int) = 0
        //endex

        //ifex isNotAnimated(_Use5) && _Use5 == 0
        [HideInInspector][ToggleUI] _Use5 ("", Float) = 0
        [HideInInspector] m_start_text_pass5 (" --{reference_property:_Use5,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace5 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex5 ("Root", Int) = 0
            [TypographyText] _TextInput5 ("Text", Int) = 0
            [HDR] _TextColor5 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode5 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment5 ("Alignment", Int) = 0
            [Vector3] _Position5 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation5 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale5 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot5 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator5 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter5 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode5 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection5 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy5 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin5 ("Transform Origin", Int) = 0
                    _WindowHide5 ("Hide Count --{condition_showS:(_TypewriterMode5==1)}", Int) = 0
                    _WindowVisible5 ("Visible Count --{condition_showS:(_TypewriterMode5==1)}", Int) = 0
                    _WindowAnimating5 ("Animating Count --{condition_showS:(_TypewriterMode5==1)}", Int) = 0
                    _TypewriterSmoothness5 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering5 ("Centering", Int) = 0
                    _TypewriterCenterSmooth5 ("Centering Smooth --{condition_showS:(_TypewriterCentering5==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in5 ("In", Float) = 0
                        _InProgress5 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition5 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation5 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale5 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in5 ("In", Float) = 0

                    [HideInInspector] m_start_out5 ("Out", Float) = 0
                        _OutProgress5 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition5 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation5 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale5 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out5 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter5 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing5 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor5 ("Anchor", Int) = 0
                   _Spacing5 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing5 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter5 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection5 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy5 ("Group By", Int) = 0
                    _ScatterProgress5 ("Progress", Range(0, 1)) = 0
                    _ScatterFade5 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance5 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation5 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale5 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter5 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator5 ("Animator", Float) = 0

            [HideInInspector] m_start_effect5 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater5 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo5 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount5 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle5 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot5 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor5 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute5 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition5 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation5 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale5 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute5 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental5 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition5 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation5 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale5 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental5 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater5 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path5 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX5 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX5_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX5_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY5 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY5_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY5_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ5 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ5_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ5_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity5 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset5 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed5 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation5 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path5 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew5 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew5 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew5 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape5 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode5 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize5 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset5 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed5 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation5 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding5 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape5 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake5 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy5 ("Group By", Int) = 0
                    _ShakeIntensity5 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency5 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake5 ("Shake", Float) = 0

                [HideInInspector] m_start_outline5 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode5 ("Mode", Int) = 0
                    _OutlineWidth5 ("Width", Range(0, 1)) = 0
                    _OutlineRound5 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor5 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline5 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow5 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity5 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset5 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness5 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor5 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow5 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise5 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode5 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves5 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity5 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale5 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed5 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor5 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise5 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect5 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass5 ("", Float) = 0
        [HideInInspector] _LayerTotals5 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel5 ("Text 5", Int) = 0
        //endex

        //ifex isNotAnimated(_Use6) && _Use6 == 0
        [HideInInspector][ToggleUI] _Use6 ("", Float) = 0
        [HideInInspector] m_start_text_pass6 (" --{reference_property:_Use6,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace6 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex6 ("Root", Int) = 0
            [TypographyText] _TextInput6 ("Text", Int) = 0
            [HDR] _TextColor6 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode6 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment6 ("Alignment", Int) = 0
            [Vector3] _Position6 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation6 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale6 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot6 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator6 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter6 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode6 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection6 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy6 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin6 ("Transform Origin", Int) = 0
                    _WindowHide6 ("Hide Count --{condition_showS:(_TypewriterMode6==1)}", Int) = 0
                    _WindowVisible6 ("Visible Count --{condition_showS:(_TypewriterMode6==1)}", Int) = 0
                    _WindowAnimating6 ("Animating Count --{condition_showS:(_TypewriterMode6==1)}", Int) = 0
                    _TypewriterSmoothness6 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering6 ("Centering", Int) = 0
                    _TypewriterCenterSmooth6 ("Centering Smooth --{condition_showS:(_TypewriterCentering6==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in6 ("In", Float) = 0
                        _InProgress6 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition6 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation6 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale6 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in6 ("In", Float) = 0

                    [HideInInspector] m_start_out6 ("Out", Float) = 0
                        _OutProgress6 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition6 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation6 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale6 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out6 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter6 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing6 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor6 ("Anchor", Int) = 0
                   _Spacing6 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing6 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter6 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection6 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy6 ("Group By", Int) = 0
                    _ScatterProgress6 ("Progress", Range(0, 1)) = 0
                    _ScatterFade6 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance6 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation6 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale6 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter6 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator6 ("Animator", Float) = 0

            [HideInInspector] m_start_effect6 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater6 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo6 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount6 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle6 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot6 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor6 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute6 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition6 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation6 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale6 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute6 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental6 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition6 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation6 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale6 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental6 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater6 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path6 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX6 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX6_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX6_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY6 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY6_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY6_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ6 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ6_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ6_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity6 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset6 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed6 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation6 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path6 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew6 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew6 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew6 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape6 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode6 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize6 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset6 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed6 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation6 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding6 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape6 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake6 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy6 ("Group By", Int) = 0
                    _ShakeIntensity6 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency6 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake6 ("Shake", Float) = 0

                [HideInInspector] m_start_outline6 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode6 ("Mode", Int) = 0
                    _OutlineWidth6 ("Width", Range(0, 1)) = 0
                    _OutlineRound6 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor6 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline6 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow6 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity6 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset6 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness6 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor6 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow6 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise6 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode6 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves6 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity6 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale6 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed6 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor6 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise6 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect6 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass6 ("", Float) = 0
        [HideInInspector] _LayerTotals6 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel6 ("Text 6", Int) = 0
        //endex

        //ifex isNotAnimated(_Use7) && _Use7 == 0
        [HideInInspector][ToggleUI] _Use7 ("", Float) = 0
        [HideInInspector] m_start_text_pass7 (" --{reference_property:_Use7,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace7 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex7 ("Root", Int) = 0
            [TypographyText] _TextInput7 ("Text", Int) = 0
            [HDR] _TextColor7 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode7 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment7 ("Alignment", Int) = 0
            [Vector3] _Position7 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation7 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale7 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot7 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator7 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter7 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode7 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection7 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy7 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin7 ("Transform Origin", Int) = 0
                    _WindowHide7 ("Hide Count --{condition_showS:(_TypewriterMode7==1)}", Int) = 0
                    _WindowVisible7 ("Visible Count --{condition_showS:(_TypewriterMode7==1)}", Int) = 0
                    _WindowAnimating7 ("Animating Count --{condition_showS:(_TypewriterMode7==1)}", Int) = 0
                    _TypewriterSmoothness7 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering7 ("Centering", Int) = 0
                    _TypewriterCenterSmooth7 ("Centering Smooth --{condition_showS:(_TypewriterCentering7==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in7 ("In", Float) = 0
                        _InProgress7 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition7 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation7 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale7 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in7 ("In", Float) = 0

                    [HideInInspector] m_start_out7 ("Out", Float) = 0
                        _OutProgress7 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition7 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation7 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale7 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out7 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter7 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing7 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor7 ("Anchor", Int) = 0
                   _Spacing7 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing7 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter7 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection7 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy7 ("Group By", Int) = 0
                    _ScatterProgress7 ("Progress", Range(0, 1)) = 0
                    _ScatterFade7 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance7 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation7 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale7 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter7 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator7 ("Animator", Float) = 0

            [HideInInspector] m_start_effect7 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater7 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo7 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount7 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle7 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot7 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor7 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute7 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition7 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation7 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale7 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute7 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental7 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition7 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation7 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale7 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental7 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater7 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path7 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX7 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX7_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX7_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY7 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY7_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY7_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ7 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ7_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ7_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity7 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset7 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed7 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation7 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path7 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew7 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew7 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew7 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape7 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode7 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize7 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset7 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed7 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation7 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding7 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape7 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake7 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy7 ("Group By", Int) = 0
                    _ShakeIntensity7 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency7 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake7 ("Shake", Float) = 0

                [HideInInspector] m_start_outline7 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode7 ("Mode", Int) = 0
                    _OutlineWidth7 ("Width", Range(0, 1)) = 0
                    _OutlineRound7 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor7 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline7 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow7 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity7 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset7 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness7 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor7 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow7 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise7 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode7 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves7 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity7 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale7 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed7 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor7 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise7 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect7 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass7 ("", Float) = 0
        [HideInInspector] _LayerTotals7 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel7 ("Text 7", Int) = 0
        //endex

        //ifex isNotAnimated(_Use8) && _Use8 == 0
        [HideInInspector][ToggleUI] _Use8 ("", Float) = 0
        [HideInInspector] m_start_text_pass8 (" --{reference_property:_Use8,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace8 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex8 ("Root", Int) = 0
            [TypographyText] _TextInput8 ("Text", Int) = 0
            [HDR] _TextColor8 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode8 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment8 ("Alignment", Int) = 0
            [Vector3] _Position8 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation8 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale8 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot8 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator8 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter8 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode8 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection8 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy8 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin8 ("Transform Origin", Int) = 0
                    _WindowHide8 ("Hide Count --{condition_showS:(_TypewriterMode8==1)}", Int) = 0
                    _WindowVisible8 ("Visible Count --{condition_showS:(_TypewriterMode8==1)}", Int) = 0
                    _WindowAnimating8 ("Animating Count --{condition_showS:(_TypewriterMode8==1)}", Int) = 0
                    _TypewriterSmoothness8 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering8 ("Centering", Int) = 0
                    _TypewriterCenterSmooth8 ("Centering Smooth --{condition_showS:(_TypewriterCentering8==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in8 ("In", Float) = 0
                        _InProgress8 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition8 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation8 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale8 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in8 ("In", Float) = 0

                    [HideInInspector] m_start_out8 ("Out", Float) = 0
                        _OutProgress8 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition8 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation8 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale8 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out8 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter8 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing8 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor8 ("Anchor", Int) = 0
                   _Spacing8 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing8 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter8 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection8 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy8 ("Group By", Int) = 0
                    _ScatterProgress8 ("Progress", Range(0, 1)) = 0
                    _ScatterFade8 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance8 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation8 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale8 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter8 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator8 ("Animator", Float) = 0

            [HideInInspector] m_start_effect8 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater8 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo8 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount8 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle8 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot8 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor8 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute8 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition8 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation8 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale8 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute8 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental8 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition8 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation8 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale8 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental8 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater8 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path8 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX8 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX8_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX8_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY8 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY8_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY8_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ8 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ8_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ8_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity8 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset8 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed8 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation8 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path8 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew8 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew8 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew8 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape8 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode8 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize8 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset8 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed8 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation8 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding8 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape8 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake8 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy8 ("Group By", Int) = 0
                    _ShakeIntensity8 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency8 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake8 ("Shake", Float) = 0

                [HideInInspector] m_start_outline8 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode8 ("Mode", Int) = 0
                    _OutlineWidth8 ("Width", Range(0, 1)) = 0
                    _OutlineRound8 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor8 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline8 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow8 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity8 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset8 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness8 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor8 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow8 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise8 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode8 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves8 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity8 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale8 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed8 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor8 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise8 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect8 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass8 ("", Float) = 0
        [HideInInspector] _LayerTotals8 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel8 ("Text 8", Int) = 0
        //endex

        //ifex isNotAnimated(_Use9) && _Use9 == 0
        [HideInInspector][ToggleUI] _Use9 ("", Float) = 0
        [HideInInspector] m_start_text_pass9 (" --{reference_property:_Use9,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace9 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex9 ("Root", Int) = 0
            [TypographyText] _TextInput9 ("Text", Int) = 0
            [HDR] _TextColor9 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode9 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment9 ("Alignment", Int) = 0
            [Vector3] _Position9 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation9 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale9 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot9 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator9 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter9 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode9 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection9 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy9 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin9 ("Transform Origin", Int) = 0
                    _WindowHide9 ("Hide Count --{condition_showS:(_TypewriterMode9==1)}", Int) = 0
                    _WindowVisible9 ("Visible Count --{condition_showS:(_TypewriterMode9==1)}", Int) = 0
                    _WindowAnimating9 ("Animating Count --{condition_showS:(_TypewriterMode9==1)}", Int) = 0
                    _TypewriterSmoothness9 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering9 ("Centering", Int) = 0
                    _TypewriterCenterSmooth9 ("Centering Smooth --{condition_showS:(_TypewriterCentering9==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in9 ("In", Float) = 0
                        _InProgress9 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition9 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation9 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale9 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in9 ("In", Float) = 0

                    [HideInInspector] m_start_out9 ("Out", Float) = 0
                        _OutProgress9 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition9 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation9 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale9 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out9 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter9 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing9 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor9 ("Anchor", Int) = 0
                   _Spacing9 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing9 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter9 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection9 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy9 ("Group By", Int) = 0
                    _ScatterProgress9 ("Progress", Range(0, 1)) = 0
                    _ScatterFade9 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance9 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation9 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale9 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter9 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator9 ("Animator", Float) = 0

            [HideInInspector] m_start_effect9 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater9 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo9 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount9 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle9 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot9 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor9 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute9 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition9 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation9 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale9 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute9 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental9 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition9 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation9 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale9 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental9 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater9 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path9 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX9 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX9_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX9_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY9 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY9_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY9_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ9 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ9_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ9_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity9 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset9 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed9 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation9 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path9 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew9 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew9 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew9 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape9 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode9 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize9 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset9 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed9 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation9 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding9 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape9 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake9 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy9 ("Group By", Int) = 0
                    _ShakeIntensity9 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency9 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake9 ("Shake", Float) = 0

                [HideInInspector] m_start_outline9 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode9 ("Mode", Int) = 0
                    _OutlineWidth9 ("Width", Range(0, 1)) = 0
                    _OutlineRound9 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor9 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline9 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow9 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity9 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset9 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness9 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor9 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow9 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise9 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode9 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves9 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity9 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale9 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed9 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor9 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise9 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect9 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass9 ("", Float) = 0
        [HideInInspector] _LayerTotals9 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel9 ("Text 9", Int) = 0
        //endex

        //ifex isNotAnimated(_Use10) && _Use10 == 0
        [HideInInspector][ToggleUI] _Use10 ("", Float) = 0
        [HideInInspector] m_start_text_pass10 (" --{reference_property:_Use10,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace10 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex10 ("Root", Int) = 0
            [TypographyText] _TextInput10 ("Text", Int) = 0
            [HDR] _TextColor10 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode10 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment10 ("Alignment", Int) = 0
            [Vector3] _Position10 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation10 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale10 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot10 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator10 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter10 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode10 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection10 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy10 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin10 ("Transform Origin", Int) = 0
                    _WindowHide10 ("Hide Count --{condition_showS:(_TypewriterMode10==1)}", Int) = 0
                    _WindowVisible10 ("Visible Count --{condition_showS:(_TypewriterMode10==1)}", Int) = 0
                    _WindowAnimating10 ("Animating Count --{condition_showS:(_TypewriterMode10==1)}", Int) = 0
                    _TypewriterSmoothness10 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering10 ("Centering", Int) = 0
                    _TypewriterCenterSmooth10 ("Centering Smooth --{condition_showS:(_TypewriterCentering10==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in10 ("In", Float) = 0
                        _InProgress10 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition10 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation10 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale10 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in10 ("In", Float) = 0

                    [HideInInspector] m_start_out10 ("Out", Float) = 0
                        _OutProgress10 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition10 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation10 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale10 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out10 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter10 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing10 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor10 ("Anchor", Int) = 0
                   _Spacing10 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing10 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter10 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection10 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy10 ("Group By", Int) = 0
                    _ScatterProgress10 ("Progress", Range(0, 1)) = 0
                    _ScatterFade10 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance10 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation10 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale10 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter10 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator10 ("Animator", Float) = 0

            [HideInInspector] m_start_effect10 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater10 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo10 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount10 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle10 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot10 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor10 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute10 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition10 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation10 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale10 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute10 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental10 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition10 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation10 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale10 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental10 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater10 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path10 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX10 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX10_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX10_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY10 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY10_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY10_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ10 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ10_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ10_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity10 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset10 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed10 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation10 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path10 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew10 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew10 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew10 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape10 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode10 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize10 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset10 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed10 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation10 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding10 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape10 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake10 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy10 ("Group By", Int) = 0
                    _ShakeIntensity10 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency10 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake10 ("Shake", Float) = 0

                [HideInInspector] m_start_outline10 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode10 ("Mode", Int) = 0
                    _OutlineWidth10 ("Width", Range(0, 1)) = 0
                    _OutlineRound10 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor10 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline10 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow10 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity10 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset10 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness10 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor10 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow10 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise10 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode10 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves10 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity10 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale10 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed10 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor10 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise10 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect10 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass10 ("", Float) = 0
        [HideInInspector] _LayerTotals10 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel10 ("Text 10", Int) = 0
        //endex

        //ifex isNotAnimated(_Use11) && _Use11 == 0
        [HideInInspector][ToggleUI] _Use11 ("", Float) = 0
        [HideInInspector] m_start_text_pass11 (" --{reference_property:_Use11,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace11 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex11 ("Root", Int) = 0
            [TypographyText] _TextInput11 ("Text", Int) = 0
            [HDR] _TextColor11 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode11 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment11 ("Alignment", Int) = 0
            [Vector3] _Position11 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation11 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale11 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot11 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator11 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter11 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode11 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection11 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy11 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin11 ("Transform Origin", Int) = 0
                    _WindowHide11 ("Hide Count --{condition_showS:(_TypewriterMode11==1)}", Int) = 0
                    _WindowVisible11 ("Visible Count --{condition_showS:(_TypewriterMode11==1)}", Int) = 0
                    _WindowAnimating11 ("Animating Count --{condition_showS:(_TypewriterMode11==1)}", Int) = 0
                    _TypewriterSmoothness11 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering11 ("Centering", Int) = 0
                    _TypewriterCenterSmooth11 ("Centering Smooth --{condition_showS:(_TypewriterCentering11==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in11 ("In", Float) = 0
                        _InProgress11 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition11 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation11 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale11 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in11 ("In", Float) = 0

                    [HideInInspector] m_start_out11 ("Out", Float) = 0
                        _OutProgress11 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition11 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation11 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale11 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out11 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter11 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing11 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor11 ("Anchor", Int) = 0
                   _Spacing11 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing11 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter11 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection11 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy11 ("Group By", Int) = 0
                    _ScatterProgress11 ("Progress", Range(0, 1)) = 0
                    _ScatterFade11 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance11 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation11 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale11 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter11 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator11 ("Animator", Float) = 0

            [HideInInspector] m_start_effect11 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater11 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo11 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount11 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle11 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot11 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor11 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute11 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition11 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation11 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale11 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute11 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental11 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition11 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation11 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale11 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental11 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater11 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path11 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX11 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX11_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX11_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY11 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY11_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY11_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ11 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ11_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ11_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity11 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset11 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed11 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation11 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path11 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew11 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew11 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew11 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape11 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode11 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize11 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset11 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed11 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation11 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding11 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape11 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake11 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy11 ("Group By", Int) = 0
                    _ShakeIntensity11 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency11 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake11 ("Shake", Float) = 0

                [HideInInspector] m_start_outline11 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode11 ("Mode", Int) = 0
                    _OutlineWidth11 ("Width", Range(0, 1)) = 0
                    _OutlineRound11 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor11 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline11 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow11 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity11 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset11 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness11 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor11 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow11 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise11 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode11 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves11 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity11 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale11 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed11 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor11 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise11 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect11 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass11 ("", Float) = 0
        [HideInInspector] _LayerTotals11 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel11 ("Text 11", Int) = 0
        //endex

        //ifex isNotAnimated(_Use12) && _Use12 == 0
        [HideInInspector][ToggleUI] _Use12 ("", Float) = 0
        [HideInInspector] m_start_text_pass12 (" --{reference_property:_Use12,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace12 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex12 ("Root", Int) = 0
            [TypographyText] _TextInput12 ("Text", Int) = 0
            [HDR] _TextColor12 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode12 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment12 ("Alignment", Int) = 0
            [Vector3] _Position12 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation12 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale12 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot12 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator12 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter12 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode12 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection12 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy12 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin12 ("Transform Origin", Int) = 0
                    _WindowHide12 ("Hide Count --{condition_showS:(_TypewriterMode12==1)}", Int) = 0
                    _WindowVisible12 ("Visible Count --{condition_showS:(_TypewriterMode12==1)}", Int) = 0
                    _WindowAnimating12 ("Animating Count --{condition_showS:(_TypewriterMode12==1)}", Int) = 0
                    _TypewriterSmoothness12 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering12 ("Centering", Int) = 0
                    _TypewriterCenterSmooth12 ("Centering Smooth --{condition_showS:(_TypewriterCentering12==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in12 ("In", Float) = 0
                        _InProgress12 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition12 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation12 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale12 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in12 ("In", Float) = 0

                    [HideInInspector] m_start_out12 ("Out", Float) = 0
                        _OutProgress12 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition12 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation12 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale12 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out12 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter12 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing12 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor12 ("Anchor", Int) = 0
                   _Spacing12 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing12 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter12 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection12 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy12 ("Group By", Int) = 0
                    _ScatterProgress12 ("Progress", Range(0, 1)) = 0
                    _ScatterFade12 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance12 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation12 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale12 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter12 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator12 ("Animator", Float) = 0

            [HideInInspector] m_start_effect12 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater12 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo12 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount12 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle12 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot12 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor12 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute12 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition12 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation12 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale12 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute12 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental12 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition12 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation12 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale12 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental12 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater12 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path12 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX12 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX12_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX12_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY12 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY12_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY12_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ12 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ12_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ12_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity12 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset12 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed12 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation12 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path12 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew12 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew12 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew12 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape12 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode12 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize12 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset12 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed12 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation12 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding12 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape12 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake12 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy12 ("Group By", Int) = 0
                    _ShakeIntensity12 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency12 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake12 ("Shake", Float) = 0

                [HideInInspector] m_start_outline12 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode12 ("Mode", Int) = 0
                    _OutlineWidth12 ("Width", Range(0, 1)) = 0
                    _OutlineRound12 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor12 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline12 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow12 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity12 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset12 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness12 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor12 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow12 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise12 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode12 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves12 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity12 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale12 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed12 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor12 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise12 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect12 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass12 ("", Float) = 0
        [HideInInspector] _LayerTotals12 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel12 ("Text 12", Int) = 0
        //endex

        //ifex isNotAnimated(_Use13) && _Use13 == 0
        [HideInInspector][ToggleUI] _Use13 ("", Float) = 0
        [HideInInspector] m_start_text_pass13 (" --{reference_property:_Use13,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace13 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex13 ("Root", Int) = 0
            [TypographyText] _TextInput13 ("Text", Int) = 0
            [HDR] _TextColor13 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode13 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment13 ("Alignment", Int) = 0
            [Vector3] _Position13 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation13 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale13 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot13 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator13 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter13 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode13 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection13 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy13 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin13 ("Transform Origin", Int) = 0
                    _WindowHide13 ("Hide Count --{condition_showS:(_TypewriterMode13==1)}", Int) = 0
                    _WindowVisible13 ("Visible Count --{condition_showS:(_TypewriterMode13==1)}", Int) = 0
                    _WindowAnimating13 ("Animating Count --{condition_showS:(_TypewriterMode13==1)}", Int) = 0
                    _TypewriterSmoothness13 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering13 ("Centering", Int) = 0
                    _TypewriterCenterSmooth13 ("Centering Smooth --{condition_showS:(_TypewriterCentering13==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in13 ("In", Float) = 0
                        _InProgress13 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition13 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation13 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale13 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in13 ("In", Float) = 0

                    [HideInInspector] m_start_out13 ("Out", Float) = 0
                        _OutProgress13 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition13 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation13 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale13 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out13 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter13 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing13 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor13 ("Anchor", Int) = 0
                   _Spacing13 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing13 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter13 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection13 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy13 ("Group By", Int) = 0
                    _ScatterProgress13 ("Progress", Range(0, 1)) = 0
                    _ScatterFade13 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance13 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation13 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale13 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter13 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator13 ("Animator", Float) = 0

            [HideInInspector] m_start_effect13 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater13 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo13 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount13 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle13 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot13 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor13 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute13 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition13 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation13 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale13 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute13 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental13 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition13 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation13 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale13 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental13 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater13 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path13 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX13 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX13_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX13_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY13 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY13_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY13_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ13 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ13_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ13_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity13 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset13 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed13 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation13 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path13 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew13 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew13 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew13 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape13 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode13 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize13 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset13 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed13 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation13 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding13 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape13 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake13 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy13 ("Group By", Int) = 0
                    _ShakeIntensity13 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency13 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake13 ("Shake", Float) = 0

                [HideInInspector] m_start_outline13 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode13 ("Mode", Int) = 0
                    _OutlineWidth13 ("Width", Range(0, 1)) = 0
                    _OutlineRound13 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor13 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline13 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow13 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity13 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset13 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness13 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor13 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow13 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise13 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode13 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves13 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity13 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale13 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed13 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor13 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise13 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect13 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass13 ("", Float) = 0
        [HideInInspector] _LayerTotals13 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel13 ("Text 13", Int) = 0
        //endex

        //ifex isNotAnimated(_Use14) && _Use14 == 0
        [HideInInspector][ToggleUI] _Use14 ("", Float) = 0
        [HideInInspector] m_start_text_pass14 (" --{reference_property:_Use14,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace14 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex14 ("Root", Int) = 0
            [TypographyText] _TextInput14 ("Text", Int) = 0
            [HDR] _TextColor14 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode14 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment14 ("Alignment", Int) = 0
            [Vector3] _Position14 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation14 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale14 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot14 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator14 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter14 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode14 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection14 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy14 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin14 ("Transform Origin", Int) = 0
                    _WindowHide14 ("Hide Count --{condition_showS:(_TypewriterMode14==1)}", Int) = 0
                    _WindowVisible14 ("Visible Count --{condition_showS:(_TypewriterMode14==1)}", Int) = 0
                    _WindowAnimating14 ("Animating Count --{condition_showS:(_TypewriterMode14==1)}", Int) = 0
                    _TypewriterSmoothness14 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering14 ("Centering", Int) = 0
                    _TypewriterCenterSmooth14 ("Centering Smooth --{condition_showS:(_TypewriterCentering14==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in14 ("In", Float) = 0
                        _InProgress14 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition14 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation14 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale14 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in14 ("In", Float) = 0

                    [HideInInspector] m_start_out14 ("Out", Float) = 0
                        _OutProgress14 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition14 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation14 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale14 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out14 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter14 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing14 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor14 ("Anchor", Int) = 0
                   _Spacing14 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing14 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter14 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection14 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy14 ("Group By", Int) = 0
                    _ScatterProgress14 ("Progress", Range(0, 1)) = 0
                    _ScatterFade14 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance14 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation14 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale14 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter14 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator14 ("Animator", Float) = 0

            [HideInInspector] m_start_effect14 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater14 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo14 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount14 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle14 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot14 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor14 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute14 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition14 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation14 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale14 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute14 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental14 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition14 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation14 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale14 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental14 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater14 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path14 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX14 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX14_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX14_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY14 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY14_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY14_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ14 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ14_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ14_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity14 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset14 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed14 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation14 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path14 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew14 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew14 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew14 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape14 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode14 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize14 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset14 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed14 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation14 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding14 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape14 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake14 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy14 ("Group By", Int) = 0
                    _ShakeIntensity14 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency14 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake14 ("Shake", Float) = 0

                [HideInInspector] m_start_outline14 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode14 ("Mode", Int) = 0
                    _OutlineWidth14 ("Width", Range(0, 1)) = 0
                    _OutlineRound14 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor14 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline14 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow14 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity14 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset14 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness14 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor14 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow14 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise14 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode14 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves14 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity14 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale14 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed14 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor14 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise14 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect14 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass14 ("", Float) = 0
        [HideInInspector] _LayerTotals14 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel14 ("Text 14", Int) = 0
        //endex

        //ifex isNotAnimated(_Use15) && _Use15 == 0
        [HideInInspector][ToggleUI] _Use15 ("", Float) = 0
        [HideInInspector] m_start_text_pass15 (" --{reference_property:_Use15,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace15 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex15 ("Root", Int) = 0
            [TypographyText] _TextInput15 ("Text", Int) = 0
            [HDR] _TextColor15 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode15 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment15 ("Alignment", Int) = 0
            [Vector3] _Position15 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation15 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale15 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot15 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator15 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter15 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode15 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection15 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy15 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin15 ("Transform Origin", Int) = 0
                    _WindowHide15 ("Hide Count --{condition_showS:(_TypewriterMode15==1)}", Int) = 0
                    _WindowVisible15 ("Visible Count --{condition_showS:(_TypewriterMode15==1)}", Int) = 0
                    _WindowAnimating15 ("Animating Count --{condition_showS:(_TypewriterMode15==1)}", Int) = 0
                    _TypewriterSmoothness15 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering15 ("Centering", Int) = 0
                    _TypewriterCenterSmooth15 ("Centering Smooth --{condition_showS:(_TypewriterCentering15==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in15 ("In", Float) = 0
                        _InProgress15 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition15 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation15 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale15 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in15 ("In", Float) = 0

                    [HideInInspector] m_start_out15 ("Out", Float) = 0
                        _OutProgress15 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition15 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation15 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale15 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out15 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter15 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing15 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor15 ("Anchor", Int) = 0
                   _Spacing15 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing15 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter15 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection15 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy15 ("Group By", Int) = 0
                    _ScatterProgress15 ("Progress", Range(0, 1)) = 0
                    _ScatterFade15 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance15 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation15 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale15 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter15 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator15 ("Animator", Float) = 0

            [HideInInspector] m_start_effect15 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater15 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo15 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount15 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle15 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot15 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor15 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute15 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition15 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation15 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale15 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute15 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental15 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition15 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation15 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale15 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental15 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater15 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path15 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX15 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX15_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX15_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY15 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY15_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY15_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ15 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ15_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ15_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity15 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset15 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed15 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation15 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path15 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew15 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew15 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew15 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape15 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode15 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize15 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset15 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed15 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation15 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding15 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape15 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake15 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy15 ("Group By", Int) = 0
                    _ShakeIntensity15 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency15 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake15 ("Shake", Float) = 0

                [HideInInspector] m_start_outline15 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode15 ("Mode", Int) = 0
                    _OutlineWidth15 ("Width", Range(0, 1)) = 0
                    _OutlineRound15 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor15 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline15 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow15 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity15 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset15 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness15 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor15 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow15 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise15 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode15 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves15 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity15 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale15 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed15 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor15 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise15 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect15 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass15 ("", Float) = 0
        [HideInInspector] _LayerTotals15 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel15 ("Text 15", Int) = 0
        //endex

        //ifex isNotAnimated(_Use16) && _Use16 == 0
        [HideInInspector][ToggleUI] _Use16 ("", Float) = 0
        [HideInInspector] m_start_text_pass16 (" --{reference_property:_Use16,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace16 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex16 ("Root", Int) = 0
            [TypographyText] _TextInput16 ("Text", Int) = 0
            [HDR] _TextColor16 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode16 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment16 ("Alignment", Int) = 0
            [Vector3] _Position16 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation16 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale16 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot16 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator16 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter16 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode16 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection16 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy16 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin16 ("Transform Origin", Int) = 0
                    _WindowHide16 ("Hide Count --{condition_showS:(_TypewriterMode16==1)}", Int) = 0
                    _WindowVisible16 ("Visible Count --{condition_showS:(_TypewriterMode16==1)}", Int) = 0
                    _WindowAnimating16 ("Animating Count --{condition_showS:(_TypewriterMode16==1)}", Int) = 0
                    _TypewriterSmoothness16 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering16 ("Centering", Int) = 0
                    _TypewriterCenterSmooth16 ("Centering Smooth --{condition_showS:(_TypewriterCentering16==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in16 ("In", Float) = 0
                        _InProgress16 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition16 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation16 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale16 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in16 ("In", Float) = 0

                    [HideInInspector] m_start_out16 ("Out", Float) = 0
                        _OutProgress16 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition16 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation16 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale16 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out16 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter16 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing16 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor16 ("Anchor", Int) = 0
                   _Spacing16 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing16 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter16 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection16 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy16 ("Group By", Int) = 0
                    _ScatterProgress16 ("Progress", Range(0, 1)) = 0
                    _ScatterFade16 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance16 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation16 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale16 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter16 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator16 ("Animator", Float) = 0

            [HideInInspector] m_start_effect16 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater16 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo16 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount16 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle16 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot16 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor16 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute16 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition16 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation16 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale16 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute16 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental16 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition16 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation16 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale16 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental16 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater16 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path16 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX16 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX16_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX16_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY16 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY16_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY16_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ16 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ16_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ16_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity16 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset16 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed16 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation16 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path16 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew16 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew16 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew16 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape16 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode16 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize16 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset16 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed16 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation16 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding16 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape16 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake16 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy16 ("Group By", Int) = 0
                    _ShakeIntensity16 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency16 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake16 ("Shake", Float) = 0

                [HideInInspector] m_start_outline16 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode16 ("Mode", Int) = 0
                    _OutlineWidth16 ("Width", Range(0, 1)) = 0
                    _OutlineRound16 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor16 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline16 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow16 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity16 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset16 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness16 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor16 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow16 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise16 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode16 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves16 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity16 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale16 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed16 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor16 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise16 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect16 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass16 ("", Float) = 0
        [HideInInspector] _LayerTotals16 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel16 ("Text 16", Int) = 0
        //endex

        //ifex isNotAnimated(_Use17) && _Use17 == 0
        [HideInInspector][ToggleUI] _Use17 ("", Float) = 0
        [HideInInspector] m_start_text_pass17 (" --{reference_property:_Use17,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace17 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex17 ("Root", Int) = 0
            [TypographyText] _TextInput17 ("Text", Int) = 0
            [HDR] _TextColor17 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode17 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment17 ("Alignment", Int) = 0
            [Vector3] _Position17 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation17 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale17 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot17 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator17 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter17 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode17 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection17 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy17 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin17 ("Transform Origin", Int) = 0
                    _WindowHide17 ("Hide Count --{condition_showS:(_TypewriterMode17==1)}", Int) = 0
                    _WindowVisible17 ("Visible Count --{condition_showS:(_TypewriterMode17==1)}", Int) = 0
                    _WindowAnimating17 ("Animating Count --{condition_showS:(_TypewriterMode17==1)}", Int) = 0
                    _TypewriterSmoothness17 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering17 ("Centering", Int) = 0
                    _TypewriterCenterSmooth17 ("Centering Smooth --{condition_showS:(_TypewriterCentering17==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in17 ("In", Float) = 0
                        _InProgress17 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition17 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation17 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale17 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in17 ("In", Float) = 0

                    [HideInInspector] m_start_out17 ("Out", Float) = 0
                        _OutProgress17 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition17 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation17 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale17 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out17 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter17 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing17 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor17 ("Anchor", Int) = 0
                   _Spacing17 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing17 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter17 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection17 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy17 ("Group By", Int) = 0
                    _ScatterProgress17 ("Progress", Range(0, 1)) = 0
                    _ScatterFade17 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance17 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation17 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale17 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter17 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator17 ("Animator", Float) = 0

            [HideInInspector] m_start_effect17 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater17 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo17 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount17 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle17 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot17 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor17 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute17 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition17 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation17 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale17 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute17 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental17 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition17 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation17 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale17 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental17 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater17 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path17 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX17 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX17_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX17_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY17 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY17_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY17_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ17 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ17_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ17_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity17 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset17 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed17 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation17 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path17 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew17 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew17 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew17 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape17 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode17 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize17 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset17 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed17 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation17 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding17 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape17 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake17 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy17 ("Group By", Int) = 0
                    _ShakeIntensity17 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency17 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake17 ("Shake", Float) = 0

                [HideInInspector] m_start_outline17 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode17 ("Mode", Int) = 0
                    _OutlineWidth17 ("Width", Range(0, 1)) = 0
                    _OutlineRound17 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor17 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline17 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow17 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity17 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset17 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness17 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor17 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow17 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise17 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode17 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves17 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity17 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale17 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed17 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor17 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise17 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect17 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass17 ("", Float) = 0
        [HideInInspector] _LayerTotals17 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel17 ("Text 17", Int) = 0
        //endex

        //ifex isNotAnimated(_Use18) && _Use18 == 0
        [HideInInspector][ToggleUI] _Use18 ("", Float) = 0
        [HideInInspector] m_start_text_pass18 (" --{reference_property:_Use18,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace18 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex18 ("Root", Int) = 0
            [TypographyText] _TextInput18 ("Text", Int) = 0
            [HDR] _TextColor18 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode18 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment18 ("Alignment", Int) = 0
            [Vector3] _Position18 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation18 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale18 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot18 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator18 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter18 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode18 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection18 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy18 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin18 ("Transform Origin", Int) = 0
                    _WindowHide18 ("Hide Count --{condition_showS:(_TypewriterMode18==1)}", Int) = 0
                    _WindowVisible18 ("Visible Count --{condition_showS:(_TypewriterMode18==1)}", Int) = 0
                    _WindowAnimating18 ("Animating Count --{condition_showS:(_TypewriterMode18==1)}", Int) = 0
                    _TypewriterSmoothness18 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering18 ("Centering", Int) = 0
                    _TypewriterCenterSmooth18 ("Centering Smooth --{condition_showS:(_TypewriterCentering18==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in18 ("In", Float) = 0
                        _InProgress18 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition18 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation18 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale18 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in18 ("In", Float) = 0

                    [HideInInspector] m_start_out18 ("Out", Float) = 0
                        _OutProgress18 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition18 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation18 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale18 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out18 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter18 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing18 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor18 ("Anchor", Int) = 0
                   _Spacing18 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing18 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter18 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection18 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy18 ("Group By", Int) = 0
                    _ScatterProgress18 ("Progress", Range(0, 1)) = 0
                    _ScatterFade18 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance18 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation18 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale18 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter18 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator18 ("Animator", Float) = 0

            [HideInInspector] m_start_effect18 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater18 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo18 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount18 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle18 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot18 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor18 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute18 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition18 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation18 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale18 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute18 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental18 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition18 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation18 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale18 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental18 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater18 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path18 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX18 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX18_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX18_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY18 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY18_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY18_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ18 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ18_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ18_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity18 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset18 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed18 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation18 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path18 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew18 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew18 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew18 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape18 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode18 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize18 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset18 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed18 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation18 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding18 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape18 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake18 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy18 ("Group By", Int) = 0
                    _ShakeIntensity18 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency18 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake18 ("Shake", Float) = 0

                [HideInInspector] m_start_outline18 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode18 ("Mode", Int) = 0
                    _OutlineWidth18 ("Width", Range(0, 1)) = 0
                    _OutlineRound18 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor18 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline18 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow18 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity18 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset18 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness18 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor18 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow18 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise18 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode18 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves18 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity18 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale18 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed18 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor18 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise18 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect18 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass18 ("", Float) = 0
        [HideInInspector] _LayerTotals18 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel18 ("Text 18", Int) = 0
        //endex

        //ifex isNotAnimated(_Use19) && _Use19 == 0
        [HideInInspector][ToggleUI] _Use19 ("", Float) = 0
        [HideInInspector] m_start_text_pass19 (" --{reference_property:_Use19,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace19 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex19 ("Root", Int) = 0
            [TypographyText] _TextInput19 ("Text", Int) = 0
            [HDR] _TextColor19 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode19 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment19 ("Alignment", Int) = 0
            [Vector3] _Position19 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation19 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale19 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot19 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator19 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter19 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode19 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection19 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy19 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin19 ("Transform Origin", Int) = 0
                    _WindowHide19 ("Hide Count --{condition_showS:(_TypewriterMode19==1)}", Int) = 0
                    _WindowVisible19 ("Visible Count --{condition_showS:(_TypewriterMode19==1)}", Int) = 0
                    _WindowAnimating19 ("Animating Count --{condition_showS:(_TypewriterMode19==1)}", Int) = 0
                    _TypewriterSmoothness19 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering19 ("Centering", Int) = 0
                    _TypewriterCenterSmooth19 ("Centering Smooth --{condition_showS:(_TypewriterCentering19==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in19 ("In", Float) = 0
                        _InProgress19 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition19 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation19 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale19 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in19 ("In", Float) = 0

                    [HideInInspector] m_start_out19 ("Out", Float) = 0
                        _OutProgress19 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition19 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation19 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale19 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out19 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter19 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing19 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor19 ("Anchor", Int) = 0
                   _Spacing19 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing19 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter19 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection19 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy19 ("Group By", Int) = 0
                    _ScatterProgress19 ("Progress", Range(0, 1)) = 0
                    _ScatterFade19 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance19 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation19 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale19 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter19 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator19 ("Animator", Float) = 0

            [HideInInspector] m_start_effect19 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater19 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo19 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount19 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle19 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot19 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor19 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute19 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition19 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation19 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale19 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute19 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental19 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition19 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation19 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale19 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental19 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater19 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path19 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX19 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX19_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX19_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY19 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY19_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY19_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ19 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ19_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ19_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity19 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset19 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed19 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation19 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path19 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew19 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew19 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew19 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape19 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode19 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize19 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset19 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed19 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation19 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding19 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape19 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake19 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy19 ("Group By", Int) = 0
                    _ShakeIntensity19 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency19 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake19 ("Shake", Float) = 0

                [HideInInspector] m_start_outline19 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode19 ("Mode", Int) = 0
                    _OutlineWidth19 ("Width", Range(0, 1)) = 0
                    _OutlineRound19 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor19 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline19 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow19 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity19 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset19 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness19 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor19 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow19 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise19 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode19 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves19 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity19 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale19 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed19 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor19 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise19 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect19 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass19 ("", Float) = 0
        [HideInInspector] _LayerTotals19 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel19 ("Text 19", Int) = 0
        //endex

        //ifex isNotAnimated(_Use20) && _Use20 == 0
        [HideInInspector][ToggleUI] _Use20 ("", Float) = 0
        [HideInInspector] m_start_text_pass20 (" --{reference_property:_Use20,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace20 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex20 ("Root", Int) = 0
            [TypographyText] _TextInput20 ("Text", Int) = 0
            [HDR] _TextColor20 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode20 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment20 ("Alignment", Int) = 0
            [Vector3] _Position20 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation20 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale20 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot20 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator20 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter20 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode20 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection20 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy20 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin20 ("Transform Origin", Int) = 0
                    _WindowHide20 ("Hide Count --{condition_showS:(_TypewriterMode20==1)}", Int) = 0
                    _WindowVisible20 ("Visible Count --{condition_showS:(_TypewriterMode20==1)}", Int) = 0
                    _WindowAnimating20 ("Animating Count --{condition_showS:(_TypewriterMode20==1)}", Int) = 0
                    _TypewriterSmoothness20 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering20 ("Centering", Int) = 0
                    _TypewriterCenterSmooth20 ("Centering Smooth --{condition_showS:(_TypewriterCentering20==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in20 ("In", Float) = 0
                        _InProgress20 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition20 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation20 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale20 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in20 ("In", Float) = 0

                    [HideInInspector] m_start_out20 ("Out", Float) = 0
                        _OutProgress20 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition20 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation20 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale20 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out20 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter20 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing20 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor20 ("Anchor", Int) = 0
                   _Spacing20 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing20 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter20 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection20 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy20 ("Group By", Int) = 0
                    _ScatterProgress20 ("Progress", Range(0, 1)) = 0
                    _ScatterFade20 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance20 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation20 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale20 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter20 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator20 ("Animator", Float) = 0

            [HideInInspector] m_start_effect20 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater20 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo20 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount20 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle20 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot20 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor20 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute20 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition20 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation20 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale20 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute20 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental20 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition20 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation20 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale20 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental20 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater20 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path20 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX20 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX20_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX20_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY20 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY20_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY20_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ20 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ20_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ20_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity20 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset20 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed20 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation20 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path20 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew20 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew20 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew20 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape20 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode20 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize20 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset20 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed20 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation20 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding20 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape20 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake20 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy20 ("Group By", Int) = 0
                    _ShakeIntensity20 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency20 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake20 ("Shake", Float) = 0

                [HideInInspector] m_start_outline20 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode20 ("Mode", Int) = 0
                    _OutlineWidth20 ("Width", Range(0, 1)) = 0
                    _OutlineRound20 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor20 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline20 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow20 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity20 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset20 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness20 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor20 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow20 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise20 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode20 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves20 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity20 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale20 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed20 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor20 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise20 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect20 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass20 ("", Float) = 0
        [HideInInspector] _LayerTotals20 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel20 ("Text 20", Int) = 0
        //endex

        //ifex isNotAnimated(_Use21) && _Use21 == 0
        [HideInInspector][ToggleUI] _Use21 ("", Float) = 0
        [HideInInspector] m_start_text_pass21 (" --{reference_property:_Use21,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace21 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex21 ("Root", Int) = 0
            [TypographyText] _TextInput21 ("Text", Int) = 0
            [HDR] _TextColor21 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode21 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment21 ("Alignment", Int) = 0
            [Vector3] _Position21 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation21 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale21 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot21 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator21 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter21 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode21 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection21 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy21 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin21 ("Transform Origin", Int) = 0
                    _WindowHide21 ("Hide Count --{condition_showS:(_TypewriterMode21==1)}", Int) = 0
                    _WindowVisible21 ("Visible Count --{condition_showS:(_TypewriterMode21==1)}", Int) = 0
                    _WindowAnimating21 ("Animating Count --{condition_showS:(_TypewriterMode21==1)}", Int) = 0
                    _TypewriterSmoothness21 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering21 ("Centering", Int) = 0
                    _TypewriterCenterSmooth21 ("Centering Smooth --{condition_showS:(_TypewriterCentering21==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in21 ("In", Float) = 0
                        _InProgress21 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition21 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation21 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale21 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in21 ("In", Float) = 0

                    [HideInInspector] m_start_out21 ("Out", Float) = 0
                        _OutProgress21 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition21 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation21 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale21 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out21 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter21 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing21 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor21 ("Anchor", Int) = 0
                   _Spacing21 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing21 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter21 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection21 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy21 ("Group By", Int) = 0
                    _ScatterProgress21 ("Progress", Range(0, 1)) = 0
                    _ScatterFade21 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance21 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation21 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale21 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter21 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator21 ("Animator", Float) = 0

            [HideInInspector] m_start_effect21 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater21 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo21 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount21 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle21 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot21 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor21 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute21 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition21 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation21 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale21 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute21 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental21 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition21 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation21 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale21 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental21 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater21 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path21 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX21 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX21_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX21_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY21 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY21_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY21_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ21 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ21_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ21_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity21 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset21 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed21 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation21 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path21 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew21 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew21 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew21 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape21 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode21 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize21 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset21 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed21 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation21 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding21 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape21 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake21 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy21 ("Group By", Int) = 0
                    _ShakeIntensity21 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency21 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake21 ("Shake", Float) = 0

                [HideInInspector] m_start_outline21 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode21 ("Mode", Int) = 0
                    _OutlineWidth21 ("Width", Range(0, 1)) = 0
                    _OutlineRound21 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor21 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline21 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow21 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity21 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset21 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness21 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor21 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow21 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise21 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode21 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves21 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity21 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale21 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed21 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor21 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise21 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect21 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass21 ("", Float) = 0
        [HideInInspector] _LayerTotals21 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel21 ("Text 21", Int) = 0
        //endex

        //ifex isNotAnimated(_Use22) && _Use22 == 0
        [HideInInspector][ToggleUI] _Use22 ("", Float) = 0
        [HideInInspector] m_start_text_pass22 (" --{reference_property:_Use22,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace22 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex22 ("Root", Int) = 0
            [TypographyText] _TextInput22 ("Text", Int) = 0
            [HDR] _TextColor22 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode22 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment22 ("Alignment", Int) = 0
            [Vector3] _Position22 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation22 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale22 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot22 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator22 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter22 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode22 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection22 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy22 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin22 ("Transform Origin", Int) = 0
                    _WindowHide22 ("Hide Count --{condition_showS:(_TypewriterMode22==1)}", Int) = 0
                    _WindowVisible22 ("Visible Count --{condition_showS:(_TypewriterMode22==1)}", Int) = 0
                    _WindowAnimating22 ("Animating Count --{condition_showS:(_TypewriterMode22==1)}", Int) = 0
                    _TypewriterSmoothness22 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering22 ("Centering", Int) = 0
                    _TypewriterCenterSmooth22 ("Centering Smooth --{condition_showS:(_TypewriterCentering22==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in22 ("In", Float) = 0
                        _InProgress22 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition22 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation22 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale22 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in22 ("In", Float) = 0

                    [HideInInspector] m_start_out22 ("Out", Float) = 0
                        _OutProgress22 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition22 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation22 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale22 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out22 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter22 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing22 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor22 ("Anchor", Int) = 0
                   _Spacing22 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing22 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter22 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection22 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy22 ("Group By", Int) = 0
                    _ScatterProgress22 ("Progress", Range(0, 1)) = 0
                    _ScatterFade22 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance22 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation22 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale22 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter22 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator22 ("Animator", Float) = 0

            [HideInInspector] m_start_effect22 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater22 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo22 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount22 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle22 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot22 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor22 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute22 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition22 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation22 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale22 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute22 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental22 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition22 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation22 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale22 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental22 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater22 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path22 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX22 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX22_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX22_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY22 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY22_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY22_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ22 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ22_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ22_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity22 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset22 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed22 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation22 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path22 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew22 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew22 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew22 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape22 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode22 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize22 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset22 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed22 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation22 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding22 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape22 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake22 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy22 ("Group By", Int) = 0
                    _ShakeIntensity22 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency22 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake22 ("Shake", Float) = 0

                [HideInInspector] m_start_outline22 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode22 ("Mode", Int) = 0
                    _OutlineWidth22 ("Width", Range(0, 1)) = 0
                    _OutlineRound22 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor22 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline22 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow22 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity22 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset22 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness22 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor22 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow22 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise22 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode22 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves22 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity22 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale22 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed22 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor22 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise22 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect22 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass22 ("", Float) = 0
        [HideInInspector] _LayerTotals22 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel22 ("Text 22", Int) = 0
        //endex

        //ifex isNotAnimated(_Use23) && _Use23 == 0
        [HideInInspector][ToggleUI] _Use23 ("", Float) = 0
        [HideInInspector] m_start_text_pass23 (" --{reference_property:_Use23,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace23 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex23 ("Root", Int) = 0
            [TypographyText] _TextInput23 ("Text", Int) = 0
            [HDR] _TextColor23 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode23 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment23 ("Alignment", Int) = 0
            [Vector3] _Position23 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation23 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale23 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot23 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator23 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter23 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode23 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection23 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy23 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin23 ("Transform Origin", Int) = 0
                    _WindowHide23 ("Hide Count --{condition_showS:(_TypewriterMode23==1)}", Int) = 0
                    _WindowVisible23 ("Visible Count --{condition_showS:(_TypewriterMode23==1)}", Int) = 0
                    _WindowAnimating23 ("Animating Count --{condition_showS:(_TypewriterMode23==1)}", Int) = 0
                    _TypewriterSmoothness23 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering23 ("Centering", Int) = 0
                    _TypewriterCenterSmooth23 ("Centering Smooth --{condition_showS:(_TypewriterCentering23==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in23 ("In", Float) = 0
                        _InProgress23 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition23 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation23 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale23 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in23 ("In", Float) = 0

                    [HideInInspector] m_start_out23 ("Out", Float) = 0
                        _OutProgress23 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition23 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation23 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale23 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out23 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter23 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing23 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor23 ("Anchor", Int) = 0
                   _Spacing23 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing23 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter23 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection23 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy23 ("Group By", Int) = 0
                    _ScatterProgress23 ("Progress", Range(0, 1)) = 0
                    _ScatterFade23 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance23 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation23 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale23 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter23 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator23 ("Animator", Float) = 0

            [HideInInspector] m_start_effect23 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater23 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo23 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount23 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle23 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot23 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor23 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute23 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition23 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation23 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale23 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute23 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental23 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition23 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation23 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale23 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental23 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater23 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path23 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX23 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX23_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX23_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY23 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY23_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY23_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ23 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ23_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ23_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity23 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset23 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed23 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation23 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path23 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew23 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew23 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew23 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape23 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode23 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize23 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset23 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed23 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation23 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding23 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape23 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake23 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy23 ("Group By", Int) = 0
                    _ShakeIntensity23 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency23 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake23 ("Shake", Float) = 0

                [HideInInspector] m_start_outline23 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode23 ("Mode", Int) = 0
                    _OutlineWidth23 ("Width", Range(0, 1)) = 0
                    _OutlineRound23 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor23 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline23 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow23 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity23 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset23 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness23 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor23 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow23 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise23 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode23 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves23 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity23 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale23 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed23 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor23 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise23 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect23 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass23 ("", Float) = 0
        [HideInInspector] _LayerTotals23 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel23 ("Text 23", Int) = 0
        //endex

        //ifex isNotAnimated(_Use24) && _Use24 == 0
        [HideInInspector][ToggleUI] _Use24 ("", Float) = 0
        [HideInInspector] m_start_text_pass24 (" --{reference_property:_Use24,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace24 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex24 ("Root", Int) = 0
            [TypographyText] _TextInput24 ("Text", Int) = 0
            [HDR] _TextColor24 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode24 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment24 ("Alignment", Int) = 0
            [Vector3] _Position24 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation24 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale24 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot24 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator24 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter24 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode24 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection24 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy24 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin24 ("Transform Origin", Int) = 0
                    _WindowHide24 ("Hide Count --{condition_showS:(_TypewriterMode24==1)}", Int) = 0
                    _WindowVisible24 ("Visible Count --{condition_showS:(_TypewriterMode24==1)}", Int) = 0
                    _WindowAnimating24 ("Animating Count --{condition_showS:(_TypewriterMode24==1)}", Int) = 0
                    _TypewriterSmoothness24 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering24 ("Centering", Int) = 0
                    _TypewriterCenterSmooth24 ("Centering Smooth --{condition_showS:(_TypewriterCentering24==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in24 ("In", Float) = 0
                        _InProgress24 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition24 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation24 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale24 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in24 ("In", Float) = 0

                    [HideInInspector] m_start_out24 ("Out", Float) = 0
                        _OutProgress24 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition24 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation24 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale24 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out24 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter24 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing24 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor24 ("Anchor", Int) = 0
                   _Spacing24 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing24 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter24 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection24 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy24 ("Group By", Int) = 0
                    _ScatterProgress24 ("Progress", Range(0, 1)) = 0
                    _ScatterFade24 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance24 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation24 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale24 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter24 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator24 ("Animator", Float) = 0

            [HideInInspector] m_start_effect24 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater24 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo24 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount24 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle24 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot24 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor24 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute24 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition24 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation24 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale24 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute24 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental24 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition24 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation24 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale24 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental24 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater24 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path24 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX24 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX24_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX24_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY24 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY24_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY24_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ24 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ24_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ24_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity24 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset24 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed24 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation24 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path24 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew24 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew24 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew24 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape24 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode24 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize24 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset24 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed24 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation24 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding24 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape24 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake24 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy24 ("Group By", Int) = 0
                    _ShakeIntensity24 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency24 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake24 ("Shake", Float) = 0

                [HideInInspector] m_start_outline24 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode24 ("Mode", Int) = 0
                    _OutlineWidth24 ("Width", Range(0, 1)) = 0
                    _OutlineRound24 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor24 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline24 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow24 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity24 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset24 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness24 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor24 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow24 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise24 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode24 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves24 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity24 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale24 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed24 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor24 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise24 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect24 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass24 ("", Float) = 0
        [HideInInspector] _LayerTotals24 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel24 ("Text 24", Int) = 0
        //endex

        //ifex isNotAnimated(_Use25) && _Use25 == 0
        [HideInInspector][ToggleUI] _Use25 ("", Float) = 0
        [HideInInspector] m_start_text_pass25 (" --{reference_property:_Use25,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace25 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex25 ("Root", Int) = 0
            [TypographyText] _TextInput25 ("Text", Int) = 0
            [HDR] _TextColor25 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode25 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment25 ("Alignment", Int) = 0
            [Vector3] _Position25 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation25 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale25 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot25 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator25 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter25 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode25 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection25 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy25 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin25 ("Transform Origin", Int) = 0
                    _WindowHide25 ("Hide Count --{condition_showS:(_TypewriterMode25==1)}", Int) = 0
                    _WindowVisible25 ("Visible Count --{condition_showS:(_TypewriterMode25==1)}", Int) = 0
                    _WindowAnimating25 ("Animating Count --{condition_showS:(_TypewriterMode25==1)}", Int) = 0
                    _TypewriterSmoothness25 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering25 ("Centering", Int) = 0
                    _TypewriterCenterSmooth25 ("Centering Smooth --{condition_showS:(_TypewriterCentering25==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in25 ("In", Float) = 0
                        _InProgress25 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition25 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation25 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale25 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in25 ("In", Float) = 0

                    [HideInInspector] m_start_out25 ("Out", Float) = 0
                        _OutProgress25 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition25 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation25 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale25 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out25 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter25 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing25 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor25 ("Anchor", Int) = 0
                   _Spacing25 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing25 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter25 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection25 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy25 ("Group By", Int) = 0
                    _ScatterProgress25 ("Progress", Range(0, 1)) = 0
                    _ScatterFade25 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance25 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation25 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale25 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter25 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator25 ("Animator", Float) = 0

            [HideInInspector] m_start_effect25 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater25 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo25 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount25 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle25 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot25 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor25 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute25 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition25 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation25 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale25 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute25 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental25 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition25 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation25 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale25 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental25 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater25 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path25 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX25 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX25_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX25_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY25 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY25_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY25_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ25 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ25_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ25_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity25 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset25 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed25 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation25 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path25 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew25 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew25 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew25 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape25 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode25 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize25 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset25 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed25 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation25 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding25 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape25 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake25 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy25 ("Group By", Int) = 0
                    _ShakeIntensity25 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency25 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake25 ("Shake", Float) = 0

                [HideInInspector] m_start_outline25 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode25 ("Mode", Int) = 0
                    _OutlineWidth25 ("Width", Range(0, 1)) = 0
                    _OutlineRound25 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor25 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline25 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow25 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity25 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset25 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness25 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor25 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow25 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise25 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode25 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves25 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity25 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale25 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed25 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor25 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise25 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect25 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass25 ("", Float) = 0
        [HideInInspector] _LayerTotals25 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel25 ("Text 25", Int) = 0
        //endex

        //ifex isNotAnimated(_Use26) && _Use26 == 0
        [HideInInspector][ToggleUI] _Use26 ("", Float) = 0
        [HideInInspector] m_start_text_pass26 (" --{reference_property:_Use26,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace26 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex26 ("Root", Int) = 0
            [TypographyText] _TextInput26 ("Text", Int) = 0
            [HDR] _TextColor26 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode26 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment26 ("Alignment", Int) = 0
            [Vector3] _Position26 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation26 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale26 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot26 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator26 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter26 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode26 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection26 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy26 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin26 ("Transform Origin", Int) = 0
                    _WindowHide26 ("Hide Count --{condition_showS:(_TypewriterMode26==1)}", Int) = 0
                    _WindowVisible26 ("Visible Count --{condition_showS:(_TypewriterMode26==1)}", Int) = 0
                    _WindowAnimating26 ("Animating Count --{condition_showS:(_TypewriterMode26==1)}", Int) = 0
                    _TypewriterSmoothness26 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering26 ("Centering", Int) = 0
                    _TypewriterCenterSmooth26 ("Centering Smooth --{condition_showS:(_TypewriterCentering26==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in26 ("In", Float) = 0
                        _InProgress26 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition26 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation26 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale26 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in26 ("In", Float) = 0

                    [HideInInspector] m_start_out26 ("Out", Float) = 0
                        _OutProgress26 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition26 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation26 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale26 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out26 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter26 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing26 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor26 ("Anchor", Int) = 0
                   _Spacing26 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing26 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter26 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection26 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy26 ("Group By", Int) = 0
                    _ScatterProgress26 ("Progress", Range(0, 1)) = 0
                    _ScatterFade26 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance26 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation26 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale26 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter26 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator26 ("Animator", Float) = 0

            [HideInInspector] m_start_effect26 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater26 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo26 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount26 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle26 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot26 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor26 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute26 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition26 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation26 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale26 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute26 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental26 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition26 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation26 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale26 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental26 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater26 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path26 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX26 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX26_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX26_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY26 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY26_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY26_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ26 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ26_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ26_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity26 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset26 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed26 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation26 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path26 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew26 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew26 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew26 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape26 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode26 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize26 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset26 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed26 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation26 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding26 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape26 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake26 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy26 ("Group By", Int) = 0
                    _ShakeIntensity26 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency26 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake26 ("Shake", Float) = 0

                [HideInInspector] m_start_outline26 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode26 ("Mode", Int) = 0
                    _OutlineWidth26 ("Width", Range(0, 1)) = 0
                    _OutlineRound26 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor26 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline26 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow26 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity26 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset26 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness26 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor26 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow26 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise26 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode26 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves26 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity26 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale26 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed26 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor26 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise26 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect26 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass26 ("", Float) = 0
        [HideInInspector] _LayerTotals26 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel26 ("Text 26", Int) = 0
        //endex

        //ifex isNotAnimated(_Use27) && _Use27 == 0
        [HideInInspector][ToggleUI] _Use27 ("", Float) = 0
        [HideInInspector] m_start_text_pass27 (" --{reference_property:_Use27,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace27 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex27 ("Root", Int) = 0
            [TypographyText] _TextInput27 ("Text", Int) = 0
            [HDR] _TextColor27 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode27 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment27 ("Alignment", Int) = 0
            [Vector3] _Position27 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation27 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale27 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot27 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator27 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter27 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode27 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection27 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy27 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin27 ("Transform Origin", Int) = 0
                    _WindowHide27 ("Hide Count --{condition_showS:(_TypewriterMode27==1)}", Int) = 0
                    _WindowVisible27 ("Visible Count --{condition_showS:(_TypewriterMode27==1)}", Int) = 0
                    _WindowAnimating27 ("Animating Count --{condition_showS:(_TypewriterMode27==1)}", Int) = 0
                    _TypewriterSmoothness27 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering27 ("Centering", Int) = 0
                    _TypewriterCenterSmooth27 ("Centering Smooth --{condition_showS:(_TypewriterCentering27==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in27 ("In", Float) = 0
                        _InProgress27 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition27 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation27 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale27 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in27 ("In", Float) = 0

                    [HideInInspector] m_start_out27 ("Out", Float) = 0
                        _OutProgress27 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition27 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation27 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale27 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out27 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter27 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing27 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor27 ("Anchor", Int) = 0
                   _Spacing27 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing27 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter27 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection27 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy27 ("Group By", Int) = 0
                    _ScatterProgress27 ("Progress", Range(0, 1)) = 0
                    _ScatterFade27 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance27 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation27 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale27 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter27 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator27 ("Animator", Float) = 0

            [HideInInspector] m_start_effect27 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater27 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo27 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount27 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle27 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot27 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor27 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute27 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition27 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation27 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale27 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute27 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental27 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition27 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation27 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale27 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental27 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater27 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path27 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX27 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX27_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX27_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY27 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY27_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY27_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ27 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ27_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ27_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity27 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset27 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed27 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation27 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path27 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew27 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew27 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew27 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape27 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode27 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize27 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset27 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed27 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation27 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding27 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape27 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake27 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy27 ("Group By", Int) = 0
                    _ShakeIntensity27 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency27 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake27 ("Shake", Float) = 0

                [HideInInspector] m_start_outline27 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode27 ("Mode", Int) = 0
                    _OutlineWidth27 ("Width", Range(0, 1)) = 0
                    _OutlineRound27 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor27 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline27 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow27 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity27 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset27 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness27 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor27 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow27 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise27 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode27 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves27 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity27 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale27 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed27 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor27 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise27 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect27 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass27 ("", Float) = 0
        [HideInInspector] _LayerTotals27 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel27 ("Text 27", Int) = 0
        //endex

        //ifex isNotAnimated(_Use28) && _Use28 == 0
        [HideInInspector][ToggleUI] _Use28 ("", Float) = 0
        [HideInInspector] m_start_text_pass28 (" --{reference_property:_Use28,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace28 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex28 ("Root", Int) = 0
            [TypographyText] _TextInput28 ("Text", Int) = 0
            [HDR] _TextColor28 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode28 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment28 ("Alignment", Int) = 0
            [Vector3] _Position28 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation28 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale28 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot28 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator28 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter28 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode28 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection28 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy28 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin28 ("Transform Origin", Int) = 0
                    _WindowHide28 ("Hide Count --{condition_showS:(_TypewriterMode28==1)}", Int) = 0
                    _WindowVisible28 ("Visible Count --{condition_showS:(_TypewriterMode28==1)}", Int) = 0
                    _WindowAnimating28 ("Animating Count --{condition_showS:(_TypewriterMode28==1)}", Int) = 0
                    _TypewriterSmoothness28 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering28 ("Centering", Int) = 0
                    _TypewriterCenterSmooth28 ("Centering Smooth --{condition_showS:(_TypewriterCentering28==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in28 ("In", Float) = 0
                        _InProgress28 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition28 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation28 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale28 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in28 ("In", Float) = 0

                    [HideInInspector] m_start_out28 ("Out", Float) = 0
                        _OutProgress28 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition28 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation28 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale28 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out28 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter28 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing28 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor28 ("Anchor", Int) = 0
                   _Spacing28 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing28 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter28 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection28 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy28 ("Group By", Int) = 0
                    _ScatterProgress28 ("Progress", Range(0, 1)) = 0
                    _ScatterFade28 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance28 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation28 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale28 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter28 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator28 ("Animator", Float) = 0

            [HideInInspector] m_start_effect28 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater28 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo28 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount28 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle28 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot28 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor28 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute28 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition28 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation28 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale28 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute28 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental28 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition28 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation28 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale28 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental28 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater28 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path28 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX28 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX28_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX28_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY28 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY28_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY28_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ28 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ28_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ28_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity28 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset28 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed28 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation28 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path28 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew28 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew28 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew28 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape28 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode28 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize28 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset28 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed28 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation28 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding28 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape28 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake28 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy28 ("Group By", Int) = 0
                    _ShakeIntensity28 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency28 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake28 ("Shake", Float) = 0

                [HideInInspector] m_start_outline28 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode28 ("Mode", Int) = 0
                    _OutlineWidth28 ("Width", Range(0, 1)) = 0
                    _OutlineRound28 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor28 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline28 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow28 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity28 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset28 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness28 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor28 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow28 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise28 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode28 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves28 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity28 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale28 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed28 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor28 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise28 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect28 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass28 ("", Float) = 0
        [HideInInspector] _LayerTotals28 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel28 ("Text 28", Int) = 0
        //endex

        //ifex isNotAnimated(_Use29) && _Use29 == 0
        [HideInInspector][ToggleUI] _Use29 ("", Float) = 0
        [HideInInspector] m_start_text_pass29 (" --{reference_property:_Use29,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace29 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex29 ("Root", Int) = 0
            [TypographyText] _TextInput29 ("Text", Int) = 0
            [HDR] _TextColor29 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode29 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment29 ("Alignment", Int) = 0
            [Vector3] _Position29 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation29 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale29 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot29 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator29 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter29 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode29 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection29 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy29 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin29 ("Transform Origin", Int) = 0
                    _WindowHide29 ("Hide Count --{condition_showS:(_TypewriterMode29==1)}", Int) = 0
                    _WindowVisible29 ("Visible Count --{condition_showS:(_TypewriterMode29==1)}", Int) = 0
                    _WindowAnimating29 ("Animating Count --{condition_showS:(_TypewriterMode29==1)}", Int) = 0
                    _TypewriterSmoothness29 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering29 ("Centering", Int) = 0
                    _TypewriterCenterSmooth29 ("Centering Smooth --{condition_showS:(_TypewriterCentering29==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in29 ("In", Float) = 0
                        _InProgress29 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition29 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation29 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale29 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in29 ("In", Float) = 0

                    [HideInInspector] m_start_out29 ("Out", Float) = 0
                        _OutProgress29 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition29 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation29 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale29 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out29 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter29 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing29 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor29 ("Anchor", Int) = 0
                   _Spacing29 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing29 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter29 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection29 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy29 ("Group By", Int) = 0
                    _ScatterProgress29 ("Progress", Range(0, 1)) = 0
                    _ScatterFade29 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance29 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation29 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale29 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter29 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator29 ("Animator", Float) = 0

            [HideInInspector] m_start_effect29 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater29 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo29 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount29 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle29 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot29 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor29 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute29 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition29 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation29 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale29 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute29 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental29 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition29 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation29 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale29 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental29 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater29 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path29 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX29 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX29_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX29_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY29 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY29_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY29_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ29 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ29_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ29_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity29 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset29 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed29 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation29 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path29 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew29 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew29 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew29 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape29 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode29 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize29 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset29 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed29 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation29 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding29 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape29 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake29 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy29 ("Group By", Int) = 0
                    _ShakeIntensity29 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency29 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake29 ("Shake", Float) = 0

                [HideInInspector] m_start_outline29 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode29 ("Mode", Int) = 0
                    _OutlineWidth29 ("Width", Range(0, 1)) = 0
                    _OutlineRound29 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor29 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline29 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow29 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity29 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset29 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness29 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor29 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow29 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise29 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode29 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves29 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity29 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale29 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed29 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor29 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise29 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect29 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass29 ("", Float) = 0
        [HideInInspector] _LayerTotals29 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel29 ("Text 29", Int) = 0
        //endex

        //ifex isNotAnimated(_Use30) && _Use30 == 0
        [HideInInspector][ToggleUI] _Use30 ("", Float) = 0
        [HideInInspector] m_start_text_pass30 (" --{reference_property:_Use30,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace30 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex30 ("Root", Int) = 0
            [TypographyText] _TextInput30 ("Text", Int) = 0
            [HDR] _TextColor30 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode30 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment30 ("Alignment", Int) = 0
            [Vector3] _Position30 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation30 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale30 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot30 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator30 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter30 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode30 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection30 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy30 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin30 ("Transform Origin", Int) = 0
                    _WindowHide30 ("Hide Count --{condition_showS:(_TypewriterMode30==1)}", Int) = 0
                    _WindowVisible30 ("Visible Count --{condition_showS:(_TypewriterMode30==1)}", Int) = 0
                    _WindowAnimating30 ("Animating Count --{condition_showS:(_TypewriterMode30==1)}", Int) = 0
                    _TypewriterSmoothness30 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering30 ("Centering", Int) = 0
                    _TypewriterCenterSmooth30 ("Centering Smooth --{condition_showS:(_TypewriterCentering30==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in30 ("In", Float) = 0
                        _InProgress30 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition30 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation30 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale30 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in30 ("In", Float) = 0

                    [HideInInspector] m_start_out30 ("Out", Float) = 0
                        _OutProgress30 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition30 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation30 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale30 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out30 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter30 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing30 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor30 ("Anchor", Int) = 0
                   _Spacing30 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing30 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter30 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection30 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy30 ("Group By", Int) = 0
                    _ScatterProgress30 ("Progress", Range(0, 1)) = 0
                    _ScatterFade30 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance30 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation30 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale30 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter30 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator30 ("Animator", Float) = 0

            [HideInInspector] m_start_effect30 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater30 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo30 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount30 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle30 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot30 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor30 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute30 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition30 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation30 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale30 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute30 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental30 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition30 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation30 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale30 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental30 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater30 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path30 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX30 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX30_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX30_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY30 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY30_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY30_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ30 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ30_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ30_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity30 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset30 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed30 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation30 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path30 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew30 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew30 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew30 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape30 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode30 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize30 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset30 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed30 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation30 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding30 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape30 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake30 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy30 ("Group By", Int) = 0
                    _ShakeIntensity30 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency30 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake30 ("Shake", Float) = 0

                [HideInInspector] m_start_outline30 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode30 ("Mode", Int) = 0
                    _OutlineWidth30 ("Width", Range(0, 1)) = 0
                    _OutlineRound30 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor30 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline30 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow30 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity30 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset30 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness30 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor30 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow30 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise30 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode30 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves30 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity30 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale30 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed30 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor30 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise30 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect30 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass30 ("", Float) = 0
        [HideInInspector] _LayerTotals30 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel30 ("Text 30", Int) = 0
        //endex

        //ifex isNotAnimated(_Use31) && _Use31 == 0
        [HideInInspector][ToggleUI] _Use31 ("", Float) = 0
        [HideInInspector] m_start_text_pass31 (" --{reference_property:_Use31,button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/text/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _WorldSpace31 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _RootIndex31 ("Root", Int) = 0
            [TypographyText] _TextInput31 ("Text", Int) = 0
            [HDR] _TextColor31 ("Color", Color) = (1, 1, 1, 1)
            [ThryWideEnum(Normal, 0, Multiply, 1, Screen, 2, Overlay, 3, Add, 4, Invert, 5)] _BlendMode31 ("Blend Mode", Int) = 0
            [TypographyAlignment] _HorizontalAlignment31 ("Alignment", Int) = 0
            [Vector3] _Position31 ("Position", Vector) = (0, 0, 0, 0)
            [Vector3] _Rotation31 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _Scale31 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _Pivot31 ("Pivot", Vector) = (0, 0, 0, 0)

            [HideInInspector] m_start_animator31 ("Animator", Float) = 0
                [HideInInspector] m_start_typewriter31 ("Typewriter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/typewriter/}}}", Float) = 0
                    [Enum(Sequential, 0, Window, 1)] _TypewriterMode31 ("Mode", Int) = 0
                    [Enum(Forward, 0, Backward, 1, Center Out, 2, Center In, 3, Random, 4)] _TypewriterDirection31 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterGroupBy31 ("Group By", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _TypewriterTransformOrigin31 ("Transform Origin", Int) = 0
                    _WindowHide31 ("Hide Count --{condition_showS:(_TypewriterMode31==1)}", Int) = 0
                    _WindowVisible31 ("Visible Count --{condition_showS:(_TypewriterMode31==1)}", Int) = 0
                    _WindowAnimating31 ("Animating Count --{condition_showS:(_TypewriterMode31==1)}", Int) = 0
                    _TypewriterSmoothness31 ("Fade Width", Range(0, 32)) = 4
                    [Enum(Off, 0, On, 1)] _TypewriterCentering31 ("Centering", Int) = 0
                    _TypewriterCenterSmooth31 ("Centering Smooth --{condition_showS:(_TypewriterCentering31==1)}", Range(0, 1)) = 1

                    [HideInInspector] m_start_in31 ("In", Float) = 0
                        _InProgress31 ("Progress", Range(0, 1)) = 1
                        [Vector3] _InPosition31 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _InRotation31 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _InScale31 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_in31 ("In", Float) = 0

                    [HideInInspector] m_start_out31 ("Out", Float) = 0
                        _OutProgress31 ("Progress", Range(0, 1)) = 0
                        [Vector3] _OutPosition31 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutRotation31 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _OutScale31 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_out31 ("Out", Float) = 0
                [HideInInspector] m_end_typewriter31 ("Typewriter", Float) = 0

                [HideInInspector] m_start_spacing31 ("Kerning & Tracking--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/kerning-tracking/}}}", Float) = 0
                   [Enum(Center, 0, Left, 1, Right, 2)] _SpacingAnchor31 ("Anchor", Int) = 0
                   _Spacing31 ("Spacing", Range(-1, 1)) = 0
                [HideInInspector] m_end_spacing31 ("Kerning & Tracking", Float) = 0

                [HideInInspector] m_start_scatter31 ("Scatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/scatter/}}}", Float) = 0
                    [Enum(Random, 0, Up, 1, Down, 2, Left, 3, Right, 4)] _ScatterDirection31 ("Direction", Int) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ScatterGroupBy31 ("Group By", Int) = 0
                    _ScatterProgress31 ("Progress", Range(0, 1)) = 0
                    _ScatterFade31 ("Fade", Range(0, 1)) = 1
                    [Vector3] _ScatterDistance31 ("Distance", Vector) = (3, 3, 0, 0)
                    [Vector3] _ScatterRotation31 ("Rotation", Vector) = (0, 0, 45, 0)
                    [Vector3] _ScatterScale31 ("Scale", Vector) = (1, 1, 1, 0)
                [HideInInspector] m_end_scatter31 ("Scatter", Float) = 0
            [HideInInspector] m_end_animator31 ("Animator", Float) = 0

            [HideInInspector] m_start_effect31 ("Effector", Float) = 0
                [HideInInspector] m_start_repeater31 ("Repeater--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/repeater/}}}", Float) = 0
                    [Helpbox] _RepeaterCountInfo31 ("Count is animatable from 0 up to the baked value. Increasing further requires regeneration.", Float) = 0
                    [IntRange] _RepeaterCount31 ("Count", Range(1, 16)) = 1
                    [Enum(Solid, 0, Outline, 1)] _RepeaterStyle31 ("Style", Int) = 0
                    [Vector3] _RepeaterPivot31 ("Pivot", Vector) = (0, 0, 0, 0)
                    [HDR] _RepeaterColor31 ("Color", Color) = (1, 1, 1, 1)

                    [HideInInspector] m_start_repeater_absolute31 ("Absolute", Float) = 0
                        [Vector3] _RepeaterAbsolutePosition31 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteRotation31 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterAbsoluteScale31 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_absolute31 ("Absolute", Float) = 0

                    [HideInInspector] m_start_repeater_incremental31 ("Incremental", Float) = 0
                        [Vector3] _RepeaterIncrementalPosition31 ("Position", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalRotation31 ("Rotation", Vector) = (0, 0, 0, 0)
                        [Vector3] _RepeaterIncrementalScale31 ("Scale", Vector) = (1, 1, 1, 0)
                    [HideInInspector] m_end_repeater_incremental31 ("Incremental", Float) = 0
                [HideInInspector] m_end_repeater31 ("Repeater", Float) = 0

                [HideInInspector] m_start_curve_path31 ("Curve Path--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/curve-path/}}}", Float) = 0
                    [TypographyBakedCurve]_CurveX31 ("X Curve", Int) = 0
                    [HideInInspector]_CurveDataX31_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataX31_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveY31 ("Y Curve", Int) = 0
                    [HideInInspector]_CurveDataY31_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataY31_1 ("", Vector) = (0, 0, 0, 0)
                    [TypographyBakedCurve]_CurveZ31 ("Z Curve", Int) = 0
                    [HideInInspector]_CurveDataZ31_0 ("", Vector) = (0, 0, 0, 0)
                    [HideInInspector]_CurveDataZ31_1 ("", Vector) = (0, 0, 0, 0)
                    _CurveIntensity31 ("Intensity", Range(0, 1)) = 0
                    _CurveOffset31 ("Offset", Range(0, 1)) = 0
                    _CurveSpeed31 ("Speed", Range(-1, 1)) = 0
                    _CurveRotation31 ("Rotation", Range(0, 1)) = 0
                [HideInInspector] m_end_curve_path31 ("Curve Path", Float) = 0

                [HideInInspector] m_start_skew31 ("Skew--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/skew/}}}", Float) = 0
                    _Skew31 ("Skew", Range(-45, 45)) = 0
                [HideInInspector] m_end_skew31 ("Skew", Float) = 0

                [HideInInspector] m_start_path_shape31 ("Path Shape--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/path-shape/}}}", Float) = 0
                    [Enum(Off, 0, Circle, 1, Rectangle, 2)] _PathShapeMode31 ("Mode", Int) = 0
                    [Vector2] _PathShapeSize31 ("Size", Vector) = (5, 5, 0, 0)
                    _PathShapeOffset31 ("Offset", Range(0, 1)) = 0
                    _PathShapeSpeed31 ("Speed", Range(-1, 1)) = 0
                    _PathShapeRotation31 ("Rotation", Range(-1, 1)) = 1
                    _PathShapeStanding31 ("Standing", Range(-1, 1)) = 0
                [HideInInspector] m_end_path_shape31 ("Path Shape", Float) = 0

                [HideInInspector] m_start_shake31 ("Shake--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shake/}}}", Float) = 0
                    [Enum(Character, 0, Word, 1, Line, 2, Text, 3)] _ShakeGroupBy31 ("Group By", Int) = 0
                    _ShakeIntensity31 ("Intensity", Range(0, 1)) = 0
                    _ShakeFrequency31 ("Frequency", Range(0, 20)) = 20
                [HideInInspector] m_end_shake31 ("Shake", Float) = 0

                [HideInInspector] m_start_outline31 ("Outline--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/outline/}}}", Float) = 0
                    [Enum(Outline, 0, Stroke, 1)] _OutlineMode31 ("Mode", Int) = 0
                    _OutlineWidth31 ("Width", Range(0, 1)) = 0
                    _OutlineRound31 ("Round", Range(0, 1)) = 0
                    [HDR]_OutlineColor31 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_outline31 ("Outline", Float) = 0

                [HideInInspector] m_start_shadow31 ("Shadow--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/shadow/}}}", Float) = 0
                    _ShadowIntensity31 ("Intensity", Range(0, 1)) = 0
                    [Vector2] _ShadowOffset31 ("Offset", Vector) = (0.05, -0.05, 0, 0)
                    _ShadowSoftness31 ("Softness", Range(0, 1)) = 0.2
                    [HDR]_ShadowColor31 ("Color", Color) = (0, 0, 0, 1)
                [HideInInspector] m_end_shadow31 ("Shadow", Float) = 0

                [HideInInspector] m_start_fractal_noise31 ("Fractal Noise--{button_help:{action:{type:URL,data:https://typography.aiczk.com/typography/fractal-noise/}}}", Float) = 0
                    [Enum(Simplex, 0, Flow, 1, FBM, 2, Turbulence, 3, Ridged, 4, Marble, 5)] _NoiseMode31 ("Mode", Int) = 0
                    [IntRange] _NoiseOctaves31 ("Octaves", Range(1, 4)) = 1
                    _NoiseIntensity31 ("Intensity", Range(0, 1)) = 0
                    _NoiseScale31 ("Scale", Range(0.5, 3)) = 1
                    _NoiseSpeed31 ("Speed", Range(0, 1)) = 0.1
                    [HDR]_NoiseColor31 ("Color", Color) = (1, 1, 1, 1)
                [HideInInspector] m_end_fractal_noise31 ("Fractal Noise", Float) = 0
            [HideInInspector] m_end_effect31 ("Effector", Float) = 0
        [HideInInspector] m_end_text_pass31 ("", Float) = 0
        [HideInInspector] _LayerTotals31 ("", Vector) = (0, 0, 0, 0)
        [TypographyDynamicThryLabel] _TextLabel31 ("Text 31", Int) = 0
        //endex
        // <<< AUTOGEN_LAYERS_END >>>

        [HideInInspector] m_start_rendering_settings ("Rendering Settings--{button_help:{action:{type:URL,data:https://typography.aiczk.com/common/rendering-settings/}}}", Float) = 0
            [Enum(UnityEngine.Rendering.CullMode)] _Cull ("Cull", Float) = 2
            [Enum(UnityEngine.Rendering.CompareFunction)] _ZTest ("ZTest", Float) = 4
            [Enum(UnityEngine.Rendering.BlendMode)] _SourceBlend ("Source Blend", Float) = 1
            [Enum(UnityEngine.Rendering.BlendMode)] _DestinationBlend ("Destination Blend", Float) = 10
            [Enum(Off, 0, On, 1)] _ZWrite ("ZWrite", Int) = 1
            // Off = stencil-only marker (color discarded). Use with another material for knock-out.
            [Enum(Off, 0, On, 15)] _ColorMask ("Color Mask", Int) = 15
            _AlphaCutoff ("Alpha Cutoff", Range(0, 1)) = 0.0001
            _FadeDistance ("Fade Distance", Float) = 100

            [HideInInspector] m_start_stencil_settings ("Stencil--{button_help:{action:{type:URL,data:https://typography.aiczk.com/common/stencil/}}}", Float) = 0
                [IntRange] _TextStencilRef ("Reference", Range(0, 255)) = 0
                [IntRange] _TextStencilReadMask ("Read Mask", Range(0, 255)) = 255
                [IntRange] _TextStencilWriteMask ("Write Mask", Range(0, 255)) = 255
                [Enum(UnityEngine.Rendering.CompareFunction)] _TextStencilComp ("Compare", Float) = 8
                [Enum(UnityEngine.Rendering.StencilOp)] _TextStencilPass ("Pass", Float) = 0
                [Enum(UnityEngine.Rendering.StencilOp)] _TextStencilFail ("Fail", Float) = 0
                [Enum(UnityEngine.Rendering.StencilOp)] _TextStencilZFail ("ZFail", Float) = 0
            [HideInInspector] m_end_stencil_settings ("Stencil", Float) = 0

            [HideInInspector] m_start_internal_settings ("Internal", Float) = 0
                _FontTexture ("Font Texture", 2D) = "white" {}
                _MTSDFParams ("MTSDF Params", Vector) = (1, 0, 1, 1)
            [HideInInspector] m_end_internal_settings ("Internal", Float) = 0
        [HideInInspector] m_end_rendering_settings ("Rendering Settings", Float) = 0

    }

    CustomEditor "Thry.ShaderEditor"

    SubShader
    {
        ZWrite [_ZWrite]
        Cull [_Cull]
        ZTest [_ZTest]
        Blend [_SourceBlend] [_DestinationBlend]
        ColorMask [_ColorMask]

        Tags
        {
            "RenderType" = "Transparent"
            "Queue" = "Transparent+1"
            "IsEmissive" = "true"
            "DisableBatching" = "true"
            "ForceNoShadowCasting" = "true"
            "IgnoreProjector" = "true"
            "PreviewType" = "Plane"
            "VRCFallback" = "Hidden"
        }

        // Strip GrabPass only when every layer is guaranteed unable to request
        // a non-Normal blend. Reading the source properties here avoids a stale
        // derived material flag after Paste, Reset, Undo, or animation tagging.
        //ifex ((isNotAnimated(_Use0) && _Use0 == 0) || (isNotAnimated(_BlendMode0) && _BlendMode0 == 0)) && ((isNotAnimated(_Use1) && _Use1 == 0) || (isNotAnimated(_BlendMode1) && _BlendMode1 == 0)) && ((isNotAnimated(_Use2) && _Use2 == 0) || (isNotAnimated(_BlendMode2) && _BlendMode2 == 0)) && ((isNotAnimated(_Use3) && _Use3 == 0) || (isNotAnimated(_BlendMode3) && _BlendMode3 == 0)) && ((isNotAnimated(_Use4) && _Use4 == 0) || (isNotAnimated(_BlendMode4) && _BlendMode4 == 0)) && ((isNotAnimated(_Use5) && _Use5 == 0) || (isNotAnimated(_BlendMode5) && _BlendMode5 == 0)) && ((isNotAnimated(_Use6) && _Use6 == 0) || (isNotAnimated(_BlendMode6) && _BlendMode6 == 0)) && ((isNotAnimated(_Use7) && _Use7 == 0) || (isNotAnimated(_BlendMode7) && _BlendMode7 == 0)) && ((isNotAnimated(_Use8) && _Use8 == 0) || (isNotAnimated(_BlendMode8) && _BlendMode8 == 0)) && ((isNotAnimated(_Use9) && _Use9 == 0) || (isNotAnimated(_BlendMode9) && _BlendMode9 == 0)) && ((isNotAnimated(_Use10) && _Use10 == 0) || (isNotAnimated(_BlendMode10) && _BlendMode10 == 0)) && ((isNotAnimated(_Use11) && _Use11 == 0) || (isNotAnimated(_BlendMode11) && _BlendMode11 == 0)) && ((isNotAnimated(_Use12) && _Use12 == 0) || (isNotAnimated(_BlendMode12) && _BlendMode12 == 0)) && ((isNotAnimated(_Use13) && _Use13 == 0) || (isNotAnimated(_BlendMode13) && _BlendMode13 == 0)) && ((isNotAnimated(_Use14) && _Use14 == 0) || (isNotAnimated(_BlendMode14) && _BlendMode14 == 0)) && ((isNotAnimated(_Use15) && _Use15 == 0) || (isNotAnimated(_BlendMode15) && _BlendMode15 == 0)) && ((isNotAnimated(_Use16) && _Use16 == 0) || (isNotAnimated(_BlendMode16) && _BlendMode16 == 0)) && ((isNotAnimated(_Use17) && _Use17 == 0) || (isNotAnimated(_BlendMode17) && _BlendMode17 == 0)) && ((isNotAnimated(_Use18) && _Use18 == 0) || (isNotAnimated(_BlendMode18) && _BlendMode18 == 0)) && ((isNotAnimated(_Use19) && _Use19 == 0) || (isNotAnimated(_BlendMode19) && _BlendMode19 == 0)) && ((isNotAnimated(_Use20) && _Use20 == 0) || (isNotAnimated(_BlendMode20) && _BlendMode20 == 0)) && ((isNotAnimated(_Use21) && _Use21 == 0) || (isNotAnimated(_BlendMode21) && _BlendMode21 == 0)) && ((isNotAnimated(_Use22) && _Use22 == 0) || (isNotAnimated(_BlendMode22) && _BlendMode22 == 0)) && ((isNotAnimated(_Use23) && _Use23 == 0) || (isNotAnimated(_BlendMode23) && _BlendMode23 == 0)) && ((isNotAnimated(_Use24) && _Use24 == 0) || (isNotAnimated(_BlendMode24) && _BlendMode24 == 0)) && ((isNotAnimated(_Use25) && _Use25 == 0) || (isNotAnimated(_BlendMode25) && _BlendMode25 == 0)) && ((isNotAnimated(_Use26) && _Use26 == 0) || (isNotAnimated(_BlendMode26) && _BlendMode26 == 0)) && ((isNotAnimated(_Use27) && _Use27 == 0) || (isNotAnimated(_BlendMode27) && _BlendMode27 == 0)) && ((isNotAnimated(_Use28) && _Use28 == 0) || (isNotAnimated(_BlendMode28) && _BlendMode28 == 0)) && ((isNotAnimated(_Use29) && _Use29 == 0) || (isNotAnimated(_BlendMode29) && _BlendMode29 == 0)) && ((isNotAnimated(_Use30) && _Use30 == 0) || (isNotAnimated(_BlendMode30) && _BlendMode30 == 0)) && ((isNotAnimated(_Use31) && _Use31 == 0) || (isNotAnimated(_BlendMode31) && _BlendMode31 == 0))
        GrabPass { "_TextGrabTexture" }
        //endex

        Pass
        {
            Name "Text"

            Stencil
            {
                Ref [_TextStencilRef]
                ReadMask [_TextStencilReadMask]
                WriteMask [_TextStencilWriteMask]
                Comp [_TextStencilComp]
                Pass [_TextStencilPass]
                Fail [_TextStencilFail]
                ZFail [_TextStencilZFail]
            }

            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 4.5
            #pragma multi_compile_instancing
            #pragma fragmentoption ARB_precision_hint_fastest
            #pragma skip_variants DYNAMICLIGHTMAP_ON LIGHTMAP_ON LIGHTMAP_SHADOW_MIXING DIRLIGHTMAP_COMBINED SHADOWS_SHADOWMASK

            #include "UnityCG.cginc"

            // Inline sampler naming: Unity binds based on substrings (Linear/Clamp), so font sampling
            // stays correct regardless of how the end user's atlas texture import is configured.
            Texture2D _FontTexture;
            SamplerState sampler_LinearClamp;
            // One variable per line — Thry's Lock In Optimizer rewrites comma-separated decls into invalid HLSL.
            float4 _MTSDFParams;
            float _AlphaCutoff;
            float4 _CameraPosition;
            float4 _CameraRotation;
            float _CameraFOV;
            float _VRScreenDistance;
            float _FadeDistance;
            sampler2D _TextGrabTexture;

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
            #include "Include/TextGroup.hlsl"
            #include "Include/Core.hlsl"
            #include "Include/Noise.hlsl"
            #include "Include/Curve.hlsl"
            #include "Include/Path.hlsl"
            #include "Include/Effects.hlsl"

            struct VisibilityComponent { float use; };
            struct TransformComponent { float4 position, rotation, scale, pivot; int world_space, root_index; };
            struct AppearanceComponent { float4 color; int blend_mode; };
            struct TypewriterPhase { float progress; float4 position, rotation, scale; };
            struct WindowComponent { int hide, visible, animating; };
            struct TypewriterComponent { int mode, direction, group_by, transform_origin, centering; float smoothness, center_smooth; TypewriterPhase in_phase; TypewriterPhase out_phase; WindowComponent window; };
            struct SpacingComponent { float spacing; int anchor; };
            struct SkewComponent { float angle; };
            struct CurveComponent { float4 x_0, x_1, y_0, y_1, z_0, z_1; float intensity, offset, speed, rotation; };
            struct PathShapeComponent { int mode; float offset, speed, rotation, standing; float4 size; };
            struct ShakeComponent { float intensity, frequency; int group_by; };
            struct ScatterComponent { int direction, group_by; float progress, fade; float3 distance, rotation, scale; };
            struct OutlineComponent { int mode; float width, round; float4 color; };
            struct ShadowComponent { float intensity, softness; float2 offset; float4 color; };
            struct NoiseComponent { int mode, octaves; float intensity, scale, speed; float3 color; };
            struct LayoutComponent
            {
                int line_count, word_count, alignment;
                float max_line_width_em;          // baked at zero spacing; runtime scales by (1 + spacing)
                float text_center_y_em;           // vertical center of the complete multiline block
            };
            struct RepeaterComponent
            {
                int count;
                int style;                       // 0=Solid, 1=Outline (idx≥1 forces Stroke)
                float4 pivot, color;
                float4 absolute_position, absolute_rotation, absolute_scale;             // applied to idx≥1 only
                float4 incremental_position, incremental_rotation, incremental_scale;    // per-copy accumulation
            };

            struct TextLayer
            {
                VisibilityComponent visibility;
                TransformComponent transform;
                AppearanceComponent appearance;
                TypewriterComponent typewriter;
                SpacingComponent spacing;
                SkewComponent skew;
                CurveComponent curve;
                PathShapeComponent path_shape;
                ShakeComponent shake;
                ScatterComponent scatter;
                OutlineComponent outline;
                ShadowComponent shadow;
                NoiseComponent noise;
                RepeaterComponent repeater;
                LayoutComponent layout;
            };

            #include "Include/LayerMacros.hlsl"
            #include "Include/TextLayerBindings.hlsl"

            struct appdata_text
            {
                float4 vertex : POSITION;
                float4 normal : NORMAL;       // ((line_idx+0.5)/TEXT_LINE_IDX_RANGE, (word_idx+0.5)/TEXT_WORD_IDX_RANGE, baked_line_width_em, font_center_y_em)
                float4 tangent : TANGENT;     // (atlas_u, atlas_v, atlas_w, atlas_h)
                float4 color : COLOR;
                float4 uv : TEXCOORD0;
                float2 line_units : TEXCOORD1; // bytes: local index, count, quantized path center
                uint vid : SV_VertexID;       // corner derived as ((vid >> 1) & 1, vid & 1)
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            struct v2f
            {
                float4 vertex : SV_POSITION;
                float2 glyph_uv : TEXCOORD0;
                nointerpolation uint4 char_packed : TEXCOORD1;     // (packed_info, color.rg, color.ba, atlas_min)
                nointerpolation uint4 outline_packed : TEXCOORD2;  // (width/round, color.rg, color.ba, atlas_max)
                nointerpolation uint4 noise_packed : TEXCOORD3;
                nointerpolation uint4 shadow_packed : TEXCOORD4;   // (offset.xy, softness/intensity, color.rg, color.ba)
                float4 grabPos : TEXCOORD5;
                UNITY_VERTEX_OUTPUT_STEREO
            };

            v2f vert(appdata_text v)
            {
                v2f o;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);

                o.vertex = float4(0, 0, -1, 1);
                o.glyph_uv = 0;
                o.char_packed = uint4(0, pack_f16x2(1, 1), pack_f16x2(1, 1), 0);
                o.outline_packed = uint4(0, 0, 0, 0);
                o.noise_packed = uint4(0, 0, 0, 0);
                o.shadow_packed = uint4(0, 0, 0, 0);
                o.grabPos = float4(0, 0, 0, 1);

                // COLOR carries (char_pos, text_id, char_count, _) as Color32 bytes.
                int char_pos = (int)(v.color.r * 255.0 + 0.5);
                int text_id  = (int)(v.color.g * 255.0 + 0.5);
                uint char_count = (uint)(v.color.b * 255.0 + 0.5);

                int line_idx = (int)(v.normal.x * TEXT_LINE_IDX_RANGE + 0.001);
                int word_idx = (int)(v.normal.y * TEXT_WORD_IDX_RANGE + 0.001);
                uint2 line_unit_pairs = (uint2)v.line_units;
                uint4 line_units = uint4(
                    line_unit_pairs.x & 0xffu, (line_unit_pairs.x >> 8) & 0xffu,
                    line_unit_pairs.y & 0xffu, (line_unit_pairs.y >> 8) & 0xffu);
                float2 group_path_centers = float2(
                    (line_unit_pairs.x >> 16) & 0xffu,
                    (line_unit_pairs.y >> 16) & 0xffu) / 255.0;

                TextLayer layer = (TextLayer)0;
                [forcecase] switch(text_id)
                {
                    // <<< AUTOGEN_TEXT_DISPATCH_BEGIN >>>
                    //ifex isNotAnimated(_Use0) && _Use0 == 0
                    DISPATCH_LAYER_CASE(0)
                    //endex
                    //ifex isNotAnimated(_Use1) && _Use1 == 0
                    DISPATCH_LAYER_CASE(1)
                    //endex
                    //ifex isNotAnimated(_Use2) && _Use2 == 0
                    DISPATCH_LAYER_CASE(2)
                    //endex
                    //ifex isNotAnimated(_Use3) && _Use3 == 0
                    DISPATCH_LAYER_CASE(3)
                    //endex
                    //ifex isNotAnimated(_Use4) && _Use4 == 0
                    DISPATCH_LAYER_CASE(4)
                    //endex
                    //ifex isNotAnimated(_Use5) && _Use5 == 0
                    DISPATCH_LAYER_CASE(5)
                    //endex
                    //ifex isNotAnimated(_Use6) && _Use6 == 0
                    DISPATCH_LAYER_CASE(6)
                    //endex
                    //ifex isNotAnimated(_Use7) && _Use7 == 0
                    DISPATCH_LAYER_CASE(7)
                    //endex
                    //ifex isNotAnimated(_Use8) && _Use8 == 0
                    DISPATCH_LAYER_CASE(8)
                    //endex
                    //ifex isNotAnimated(_Use9) && _Use9 == 0
                    DISPATCH_LAYER_CASE(9)
                    //endex
                    //ifex isNotAnimated(_Use10) && _Use10 == 0
                    DISPATCH_LAYER_CASE(10)
                    //endex
                    //ifex isNotAnimated(_Use11) && _Use11 == 0
                    DISPATCH_LAYER_CASE(11)
                    //endex
                    //ifex isNotAnimated(_Use12) && _Use12 == 0
                    DISPATCH_LAYER_CASE(12)
                    //endex
                    //ifex isNotAnimated(_Use13) && _Use13 == 0
                    DISPATCH_LAYER_CASE(13)
                    //endex
                    //ifex isNotAnimated(_Use14) && _Use14 == 0
                    DISPATCH_LAYER_CASE(14)
                    //endex
                    //ifex isNotAnimated(_Use15) && _Use15 == 0
                    DISPATCH_LAYER_CASE(15)
                    //endex
                    //ifex isNotAnimated(_Use16) && _Use16 == 0
                    DISPATCH_LAYER_CASE(16)
                    //endex
                    //ifex isNotAnimated(_Use17) && _Use17 == 0
                    DISPATCH_LAYER_CASE(17)
                    //endex
                    //ifex isNotAnimated(_Use18) && _Use18 == 0
                    DISPATCH_LAYER_CASE(18)
                    //endex
                    //ifex isNotAnimated(_Use19) && _Use19 == 0
                    DISPATCH_LAYER_CASE(19)
                    //endex
                    //ifex isNotAnimated(_Use20) && _Use20 == 0
                    DISPATCH_LAYER_CASE(20)
                    //endex
                    //ifex isNotAnimated(_Use21) && _Use21 == 0
                    DISPATCH_LAYER_CASE(21)
                    //endex
                    //ifex isNotAnimated(_Use22) && _Use22 == 0
                    DISPATCH_LAYER_CASE(22)
                    //endex
                    //ifex isNotAnimated(_Use23) && _Use23 == 0
                    DISPATCH_LAYER_CASE(23)
                    //endex
                    //ifex isNotAnimated(_Use24) && _Use24 == 0
                    DISPATCH_LAYER_CASE(24)
                    //endex
                    //ifex isNotAnimated(_Use25) && _Use25 == 0
                    DISPATCH_LAYER_CASE(25)
                    //endex
                    //ifex isNotAnimated(_Use26) && _Use26 == 0
                    DISPATCH_LAYER_CASE(26)
                    //endex
                    //ifex isNotAnimated(_Use27) && _Use27 == 0
                    DISPATCH_LAYER_CASE(27)
                    //endex
                    //ifex isNotAnimated(_Use28) && _Use28 == 0
                    DISPATCH_LAYER_CASE(28)
                    //endex
                    //ifex isNotAnimated(_Use29) && _Use29 == 0
                    DISPATCH_LAYER_CASE(29)
                    //endex
                    //ifex isNotAnimated(_Use30) && _Use30 == 0
                    DISPATCH_LAYER_CASE(30)
                    //endex
                    //ifex isNotAnimated(_Use31) && _Use31 == 0
                    DISPATCH_LAYER_CASE(31)
                    //endex
                    // <<< AUTOGEN_TEXT_DISPATCH_END >>>
                    default: return o;
                }

                if (layer.visibility.use < 0.5 || char_count == 0) return o;
                if ((uint)char_pos >= char_count) return o;

                uint word_count = (uint)layer.layout.word_count;
                uint line_count = (uint)layer.layout.line_count;

                int repeater_idx = (int)(v.color.a * 255.0 + 0.5);
                if (repeater_idx >= layer.repeater.count) return o;

                TextGroupUnit typewriter_group = resolve_text_group_unit(
                    layer.typewriter.group_by,
                    char_pos, char_count,
                    word_idx, word_count,
                    line_idx, line_count);

                TypewriterResult tw = calculate_typewriter_visibility_full(
                    typewriter_group.index, typewriter_group.count,
                    layer.typewriter.mode,
                    layer.typewriter.direction,
                    (int)text_id,
                    layer.typewriter.in_phase.progress, layer.typewriter.smoothness,
                    layer.typewriter.out_phase.progress,
                    layer.typewriter.window.hide,
                    layer.typewriter.window.visible, layer.typewriter.window.animating);
                if (!tw.is_visible) return o;

                float idx_f = (float)repeater_idx;
                float3 copy_offset = float3(0, 0, 0);
                float3 copy_scale = float3(1, 1, 1);
                bool copy_rotated = false;
                float3x3 copy_rot_mat = IDENTITY_MATRIX3;
                [branch] if (repeater_idx > 0)
                {
                    float3 abs_pos = layer.repeater.absolute_position.xyz * CM_TO_METER_SCALE;
                    float3 abs_rot = layer.repeater.absolute_rotation.xyz * DEG2_RAD;
                    float3 abs_scale = layer.repeater.absolute_scale.xyz;
                    copy_offset = layer.repeater.incremental_position.xyz * idx_f * CM_TO_METER_SCALE + abs_pos;
                    float3 copy_rot = layer.repeater.incremental_rotation.xyz * idx_f * DEG2_RAD + abs_rot;
                    float3 incr_s = layer.repeater.incremental_scale.xyz;
                    [branch] if (any(abs(incr_s - 1.0) > EPSILON))
                    {
                        float3 incremental_scale = pow(abs(incr_s), idx_f);
                        if ((repeater_idx & 1) != 0)
                        {
                            incremental_scale *= float3(
                                incr_s.x < 0.0 ? -1.0 : 1.0,
                                incr_s.y < 0.0 ? -1.0 : 1.0,
                                incr_s.z < 0.0 ? -1.0 : 1.0);
                        }
                        copy_scale = incremental_scale * abs_scale;
                    }
                    else
                        copy_scale = abs_scale;
                    copy_rotated = has_rotation_radians(copy_rot);
                    [branch] if (copy_rotated)
                        copy_rot_mat = rotation_matrix(copy_rot);
                }

                int repeater_salt = repeater_idx * 1009;

                // Bake encodes each line's natural width; runtime applies alignment, spacing, and anchor.
                float baked_line_width_em = v.normal.z;

                float spacing_val = layer.spacing.spacing;
                int anchor_mode = layer.spacing.anchor;
                // Multiplicative: spacing=-1 collapses cumAdvance to 0 (full overlap), 0 = natural, +1 = double width.
                float spacing_mul = 1.0 + spacing_val;
                float alignment_offset_x = compute_line_alignment_offset_em(
                    baked_line_width_em, layer.layout.max_line_width_em, layer.layout.alignment);
                float spacing_offset_x = compute_spacing_anchor_delta_em(
                    baked_line_width_em, spacing_mul, anchor_mode);
                float anchor_offset_x = (alignment_offset_x + spacing_offset_x) * TEXT_GLYPH_SCALE;

                float layer_base_line_width_em = layer.layout.max_line_width_em;
                float layer_runtime_line_width_em = layer_base_line_width_em * spacing_mul;
                float layer_text_center_y = layer.layout.text_center_y_em * TEXT_GLYPH_SCALE;
                float font_center_y = v.normal.w * TEXT_GLYPH_SCALE;

                // Centering: shifts visible portion's center to layer center. Layer transform pivot
                // intentionally stays put (rotation/scale orbit the natural center, not the visible content).
                float anchor_offset_y = 0.0;
                [branch] if (layer.typewriter.centering > 0
                    && layer.typewriter.direction != TYPEWRITER_DIR_RANDOM
                    && layer.typewriter.group_by != TEXT_GROUP_TEXT)
                {
                    bool single_unit_window = (layer.typewriter.mode == TYPEWRITER_MODE_WINDOW)
                        && (layer.typewriter.window.visible + layer.typewriter.window.animating <= 1);
                    [branch] if (single_unit_window)
                    {
                        // Pin the sole visible unit's center to the layer origin using baked own-unit
                        // centers. CHAR frame differs: spacing applies to cum advance only, not bearing.
                        float cum = v.uv.x;
                        anchor_offset_x = (layer.typewriter.group_by == TEXT_GROUP_WORD) ? -v.uv.y * spacing_mul
                                        : (layer.typewriter.group_by == TEXT_GROUP_LINE) ? -v.uv.z * spacing_mul
                                        : -(cum * spacing_mul + (v.vertex.z - cum));
                        if (layer.typewriter.group_by == TEXT_GROUP_LINE)
                            anchor_offset_y = layer_text_center_y - v.uv.w * TEXT_GLYPH_SCALE;
                    }
                    else if (layer.typewriter.group_by != TEXT_GROUP_LINE)
                    {
                        uint centering_count = typewriter_group.count;
                        float centering_width_em = layer_runtime_line_width_em;
                        float vc;
                        [branch] if (layer.layout.line_count > 1)
                        {
                            int local_pos = (layer.typewriter.group_by == TEXT_GROUP_WORD)
                                ? (int)line_units.z : (int)line_units.x;
                            uint local_count = (layer.typewriter.group_by == TEXT_GROUP_WORD)
                                ? line_units.w : line_units.y;
                            float range_start = (float)(typewriter_group.index - local_pos);
                            vc = compute_typewriter_visible_center_in_range(
                                typewriter_group.count, layer.typewriter.mode, layer.typewriter.direction,
                                layer.typewriter.in_phase.progress, layer.typewriter.out_phase.progress,
                                layer.typewriter.window.hide, layer.typewriter.window.visible,
                                layer.typewriter.window.animating, layer.typewriter.center_smooth,
                                range_start, local_count) - range_start;
                            centering_count = max(local_count, 1u);
                            centering_width_em = baked_line_width_em * spacing_mul;
                        }
                        else
                        {
                            vc = compute_typewriter_visible_center(
                                typewriter_group.count, layer.typewriter.mode, layer.typewriter.direction,
                                layer.typewriter.in_phase.progress, layer.typewriter.out_phase.progress,
                                layer.typewriter.window.hide, layer.typewriter.window.visible,
                                layer.typewriter.window.animating, layer.typewriter.center_smooth);
                        }
                        float center_norm = ((float)centering_count * 0.5 - vc) / (float)centering_count;
                        anchor_offset_x += center_norm * centering_width_em * TEXT_GLYPH_SCALE;
                    }
                }

                float3 layer_text_center = float3(0, layer_text_center_y, 0);

                // cum_x is per-glyph cumulative-advance (no plane bearing). Scaling cum_x by spacing_mul
                // and re-adding the bearing (= v.uv.x − cum_x) keeps glyph drawing rect intact while
                // only the inter-glyph spacing scales.
                float cum_x = v.uv.x;
                float3 corner_em = float3(cum_x * spacing_mul + (v.vertex.x - cum_x) + anchor_offset_x, v.vertex.y + anchor_offset_y, 0);
                float3 center_em = float3(cum_x * spacing_mul + (v.vertex.z - cum_x) + anchor_offset_x, v.vertex.w + anchor_offset_y, 0);

                float group_pivot_y = v.uv.w * TEXT_GLYPH_SCALE + anchor_offset_y;

                [branch] if (abs(layer.skew.angle) > EPSILON)
                {
                    float skew_tan = tan(layer.skew.angle * DEG2_RAD);
                    corner_em.x += (corner_em.y - group_pivot_y) * skew_tan;
                    center_em.x += (center_em.y - group_pivot_y) * skew_tan;
                }

                float3 word_center_em = float3(v.uv.y * spacing_mul + anchor_offset_x, group_pivot_y, 0);
                float3 line_center_em = float3(v.uv.z * spacing_mul + anchor_offset_x, group_pivot_y, 0);
                float3 text_center_em = layer_text_center;

                [branch] if (layer.path_shape.mode > 0)
                {
                    uint pivot_group_mask = text_group_mask(layer.typewriter.transform_origin)
                        | text_group_mask(layer.scatter.group_by);
                    float path_offset_global = layer.path_shape.offset + _Time.y * layer.path_shape.speed;
                    float path_t = (float)char_pos / max((float)char_count, 1.0) + path_offset_global;
                    PathShapeResult ps = evaluate_path_shape(
                        layer.path_shape.mode, path_t, layer.path_shape.size.xy);

                    // Glyph orientation. right=tangent; up rotates by angle = standing * π/2
                    // from in_plane_up (s=0 flat) through ±normal (s=±1 standing out/in).
                    // in_plane_up and normal are unit and mutually orthogonal so the result
                    // stays unit and orthogonal to right (=tangent) without renormalize.
                    float3 right_axis = ps.tangent;
                    float3 path_normal = float3(0, 0, 1);
                    float3 in_plane_up = cross(path_normal, right_axis);
                    float standing_s, standing_c;
                    sincos(layer.path_shape.standing * HALF_PI, standing_s, standing_c);
                    float3 up_axis = standing_c * in_plane_up + standing_s * path_normal;

                    // r=1 reads along tangent, r=0 sideways, r=-1 opposite tangent. Twist about forward.
                    float ct, st;
                    sincos((1.0 - layer.path_shape.rotation) * HALF_PI, st, ct);

                    float baseline_y = group_pivot_y - font_center_y;
                    float2 corner_from_baseline = float2(
                        corner_em.x - center_em.x,
                        corner_em.y - baseline_y);
                    float2 center_from_baseline = float2(
                        0.0,
                        center_em.y - baseline_y);

                    float3 path_anchor = ps.position * TEXT_GLYPH_SCALE;
                    corner_em = path_anchor
                        + right_axis * (corner_from_baseline.x * ct - corner_from_baseline.y * st)
                        + up_axis    * (corner_from_baseline.x * st + corner_from_baseline.y * ct);
                    center_em = path_anchor
                        + right_axis * (center_from_baseline.x * ct - center_from_baseline.y * st)
                        + up_axis    * (center_from_baseline.x * st + center_from_baseline.y * ct);

                    // Group pivots follow the character ranges actually baked into the mesh.
                    if (text_group_mask_contains(pivot_group_mask, TEXT_GROUP_WORD))
                    {
                        float word_path_t = group_path_centers.y + path_offset_global;
                        word_center_em = evaluate_path_position(
                            layer.path_shape.mode, word_path_t, layer.path_shape.size.xy) * TEXT_GLYPH_SCALE;
                    }
                    if (text_group_mask_contains(pivot_group_mask, TEXT_GROUP_LINE))
                    {
                        float line_path_t = group_path_centers.x + path_offset_global;
                        line_center_em = evaluate_path_position(
                            layer.path_shape.mode, line_path_t, layer.path_shape.size.xy) * TEXT_GLYPH_SCALE;
                    }
                    if (text_group_mask_contains(pivot_group_mask, TEXT_GROUP_TEXT))
                    {
                        float text_path_t = max((float)char_count - 1.0, 0.0) * 0.5
                            / max((float)char_count, 1.0) + path_offset_global;
                        text_center_em = evaluate_path_position(
                            layer.path_shape.mode, text_path_t,
                            layer.path_shape.size.xy) * TEXT_GLYPH_SCALE;
                    }
                }

                // Repeater pivot: per-glyph (path-aware) when Path Shape is active, layer center otherwise.
                float3 repeater_pivot_base = (layer.path_shape.mode > 0) ? center_em : layer_text_center;
                float3 repeater_pivot = repeater_pivot_base + layer.repeater.pivot.xyz * PIVOT_SCALE_TEXT;

                float3 t = layer.transform.position.xyz * CM_TO_METER_SCALE;
                float3 pivot = layer_text_center + layer.transform.pivot.xyz * PIVOT_SCALE_TEXT;
                float3 layer_rotation_radians = layer.transform.rotation.xyz * DEG2_RAD;
                bool layer_rotated = has_rotation_radians(layer_rotation_radians);
                bool layer_scaled  = any(abs(layer.transform.scale.xyz - 1.0) > EPSILON);
                bool layer_rs_identity = !layer_rotated && !layer_scaled;
                float3x3 rs = IDENTITY_MATRIX3;
                [branch] if (!layer_rs_identity)
                {
                    float3x3 rot = layer_rotated
                        ? rotation_matrix(layer_rotation_radians)
                        : IDENTITY_MATRIX3;
                    rs = build_rotation_scale_matrix(rot, layer.transform.scale.xyz);
                }
                float3x3 root_mat; float3 root_pos;
                GET_ROOT_TRANSFORM(layer.transform.root_index, root_mat, root_pos)

                float fade_max = max(_FadeDistance, 1.0 + EPSILON);
                float fade_dist = distance(get_camera_position(), mul(unity_ObjectToWorld, float4(0, 0, 0, 1)).xyz);
                float distance_fade = saturate(1.0 - (fade_dist - 1.0) / (fade_max - 1.0));

                float normalized_pos = 0.0;
                bool curve_active = layer.curve.intensity > EPSILON;

                TypewriterDeform tw_deform;
                tw_deform.position_offset = float3(0, 0, 0);
                tw_deform.rotation = float3(0, 0, 0);
                [branch] if (tw.in_factor > EPSILON || tw.out_factor > EPSILON)
                {
                    tw_deform = calculate_typewriter_deform(
                        tw.in_factor, layer.typewriter.in_phase.position, layer.typewriter.in_phase.rotation,
                        tw.out_factor, layer.typewriter.out_phase.position, layer.typewriter.out_phase.rotation);
                }

                CurveDeform curve_deform;
                curve_deform.position_offset = float3(0, 0, 0);
                curve_deform.rotation_z = 0.0;
                [branch] if (curve_active)
                {
                    normalized_pos = (float)char_pos / max((float)char_count - 1.0, 1.0);
                    curve_deform = calculate_curve_deform(
                        normalized_pos, char_count,
                        layer.curve.intensity, layer.curve.rotation,
                        layer.curve.speed, layer.curve.offset,
                        _Time.y,
                        layer.curve.x_0, layer.curve.x_1,
                        layer.curve.y_0, layer.curve.y_1,
                        layer.curve.z_0, layer.curve.z_1);
                }

                float2 shake_off = float2(0, 0);
                [branch] if (layer.shake.intensity > EPSILON)
                {
                    TextGroupUnit shake_group = resolve_text_group_unit(
                        layer.shake.group_by,
                        char_pos, char_count,
                        word_idx, word_count,
                        line_idx, line_count);
                    int shake_hash_key = shake_group.index + repeater_salt;
                    shake_off = calculate_shake_deform(
                        shake_hash_key, _Time.y,
                        layer.shake.intensity, layer.shake.frequency);
                }

                ScatterResult scatter;
                scatter.offset = float3(0, 0, 0);
                scatter.rotation = float3(0, 0, 0);
                scatter.scale = float3(1, 1, 1);
                scatter.opacity = 1.0;
                [branch] if (layer.scatter.progress > EPSILON)
                {
                    TextGroupUnit scatter_group = resolve_text_group_unit(
                        layer.scatter.group_by,
                        char_pos, char_count,
                        word_idx, word_count,
                        line_idx, line_count);
                    int scatter_hash_key = scatter_group.index + repeater_salt;
                    scatter = calculate_scatter(
                        scatter_hash_key,
                        layer.scatter.direction, layer.scatter.progress, layer.scatter.fade,
                        layer.scatter.distance, layer.scatter.rotation, layer.scatter.scale);
                }

                TextGroupPivots group_pivots;
                group_pivots.character_pivot = center_em;
                group_pivots.word_pivot = word_center_em;
                group_pivots.line_pivot = line_center_em;
                group_pivots.text_pivot = text_center_em;
                float3 tw_pivot = resolve_text_group_pivot(layer.typewriter.transform_origin, group_pivots);
                float3 sc_pivot = resolve_text_group_pivot(layer.scatter.group_by, group_pivots);

                float3 tw_scale = lerp(float3(1,1,1), layer.typewriter.in_phase.scale.xyz, tw.in_factor)
                                * lerp(float3(1,1,1), layer.typewriter.out_phase.scale.xyz, tw.out_factor);

                // Typewriter scale and rotation share Transform Origin. Scatter keeps
                // its own Group By pivot and per-glyph scale behavior.
                float3 corner = corner_em;
                float3 glyph_center = center_em;
                apply_pivot_scale_pair(corner, glyph_center, tw_pivot, tw_scale);
                apply_pivot_rotation_xyz_pair(corner, glyph_center, tw_pivot, tw_deform.rotation);
                apply_pivot_rotation_xyz_pair(corner, glyph_center, sc_pivot, scatter.rotation);
                apply_pivot_rotation_z  (corner, glyph_center, curve_deform.rotation_z);

                // Apply effect translations to glyph center; corner inherits via offset.
                float3 glyph_center_translated = glyph_center
                    + tw_deform.position_offset + curve_deform.position_offset
                    + float3(shake_off, 0) + scatter.offset;

                float3 local_pos = glyph_center_translated + (corner - glyph_center) * scatter.scale;

                local_pos = copy_rotated
                    ? mul(copy_rot_mat, (local_pos - repeater_pivot) * copy_scale) + repeater_pivot + copy_offset
                    : (local_pos - repeater_pivot) * copy_scale + repeater_pivot + copy_offset;

                float3 world_pos = layer_rs_identity
                    ? (local_pos - pivot) + t
                    : mul(rs, local_pos - pivot) + t;
                world_pos = apply_root_transform(world_pos,
                    layer.transform.root_index, root_mat, root_pos);

                if (layer.transform.world_space == 1)
                {
                    o.vertex = project_world_space(mul(unity_ObjectToWorld, float4(world_pos, 1.0)).xyz);
                }
                else
                {
                    float3 cam_pos = _CameraPosition.xyz * CM_TO_METER_SCALE;
                    float3x3 cam_rot_inv = transpose(rotation_matrix(_CameraRotation.xyz * DEG2_RAD));
                    float tan_half_fov = tan(_CameraFOV * DEG2_RAD * 0.5);
                    #if defined(USING_STEREO_MATRICES)
                        float aspect = VR_SCREEN_ASPECT;
                    #else
                        float aspect = get_screen_aspect();
                    #endif
                    o.vertex = project_custom_camera(world_pos, cam_pos, cam_rot_inv,
                        tan_half_fov, aspect, _VRScreenDistance);
                }

                float2 quad_corner = float2((v.vid >> 1) & 1, v.vid & 1);
                o.glyph_uv = v.tangent.xy + quad_corner * v.tangent.zw;

                [branch] if (layer.noise.intensity > EPSILON && !curve_active)
                    normalized_pos = (float)char_pos / max((float)char_count - 1.0, 1.0);

                uint effective_outline_mode = (uint)layer.outline.mode;
                float4 text_color;
                text_color.rgb = max(layer.appearance.color.rgb, 0.0);
                text_color.a = saturate(layer.appearance.color.a);
                float4 outline_color;
                outline_color.rgb = max(layer.outline.color.rgb, 0.0);
                outline_color.a = saturate(layer.outline.color.a);
                [branch] if (repeater_idx > 0)
                {
                    if (layer.repeater.style == REPEATER_STYLE_OUTLINE)
                        effective_outline_mode = OUTLINE_MODE_STROKE;
                    float repeater_t = idx_f / max((float)layer.repeater.count - 1.0, 1.0);
                    float alpha_tint = lerp(1.0, layer.repeater.color.a, repeater_t);
                    text_color.rgb = max(lerp(layer.appearance.color.rgb, layer.repeater.color.rgb, repeater_t), 0.0);
                    text_color.a = saturate(layer.appearance.color.a * alpha_tint);
                    outline_color.rgb = max(lerp(layer.outline.color.rgb, layer.repeater.color.rgb, repeater_t), 0.0);
                }

                float opacity = (1.0 - tw.in_factor) * (1.0 - tw.out_factor) * scatter.opacity * distance_fade;

                o.char_packed = uint4(
                    PACK_OUTLINE_MODE(effective_outline_mode)
                        | PACK_NOISE_MODE(layer.noise.mode)
                        | PACK_BLEND_MODE(layer.appearance.blend_mode)
                        | PACK_NOISE_OCTAVES(layer.noise.octaves)
                        | PACK_OPACITY(opacity),
                    pack_f16x2(text_color.r, text_color.g),
                    pack_f16x2(text_color.b, text_color.a),
                    pack_unorm16x2(v.tangent.xy));

                o.outline_packed = uint4(
                    pack_f16x2(layer.outline.width * OUTLINE_WIDTH_EM_MAX, layer.outline.round),
                    pack_f16x2(outline_color.r, outline_color.g),
                    pack_f16x2(outline_color.b, outline_color.a),
                    pack_unorm16x2(v.tangent.xy + v.tangent.zw));

                float2 shadow_offset = clamp(layer.shadow.offset, -0.1, 0.1);
                float shadow_softness = saturate(layer.shadow.softness) * SHADOW_SOFTNESS_EM_MAX;
                float shadow_intensity = saturate(layer.shadow.intensity);
                float4 shadow_color;
                shadow_color.rgb = max(layer.shadow.color.rgb, 0.0);
                shadow_color.a = saturate(layer.shadow.color.a);
                o.shadow_packed = uint4(
                    pack_f16x2(shadow_offset.x, shadow_offset.y),
                    pack_f16x2(shadow_softness, shadow_intensity),
                    pack_f16x2(shadow_color.r, shadow_color.g),
                    pack_f16x2(shadow_color.b, shadow_color.a));

                // .w lower 16b carries color.b; upper 16b is free.
                o.noise_packed = uint4(
                    pack_f16x2(layer.noise.intensity, layer.noise.scale),
                    pack_f16x2(layer.noise.speed, normalized_pos),
                    pack_f16x2(layer.noise.color.r, layer.noise.color.g),
                    f32tof16(layer.noise.color.b));

                o.grabPos = ComputeGrabScreenPos(o.vertex);

                return o;
            }

            float4 frag(v2f i) : SV_Target
            {
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);

                uint packed_info = i.char_packed.x;
                float opacity_mult = UNPACK_OPACITY(packed_info);

                float2 glyph_uv = i.glyph_uv;

                float3 accum_color = 0;
                float accum_alpha = 0;

                float2 text_rg = unpack_f16x2(i.char_packed.y);
                float2 text_ba = unpack_f16x2(i.char_packed.z);
                float visibility = opacity_mult * text_ba.y;
                [branch] if (visibility <= 0.0)
                    discard;

                float2 outline_params = unpack_f16x2(i.outline_packed.x);
                float2 outline_rg = unpack_f16x2(i.outline_packed.y);
                float2 outline_ba = unpack_f16x2(i.outline_packed.z);
                float2 shadow_offset = unpack_f16x2(i.shadow_packed.x);
                float2 shadow_params = unpack_f16x2(i.shadow_packed.y);
                float2 shadow_rg = unpack_f16x2(i.shadow_packed.z);
                float2 shadow_ba = unpack_f16x2(i.shadow_packed.w);
                float4 atlas_rect = float4(
                    unpack_unorm16x2(i.char_packed.w),
                    unpack_unorm16x2(i.outline_packed.w));

                EffectParams params;
                params.text_color = float4(text_rg.x, text_rg.y, text_ba.x, text_ba.y);
                params.outline = float4(outline_params.x, outline_params.y, 0, 0);
                params.outline_color = float4(outline_rg.x, outline_rg.y, outline_ba.x, outline_ba.y);
                params.shadow = float4(shadow_offset.x, shadow_offset.y,
                    shadow_params.x, shadow_params.y);
                params.shadow_color = float4(shadow_rg.x, shadow_rg.y, shadow_ba.x, shadow_ba.y);

                MTSDFSample msdf;
                apply_effects(accum_color, accum_alpha, msdf, glyph_uv, atlas_rect,
                    opacity_mult, params, packed_info);

                clip(accum_alpha - _AlphaCutoff);

                float2 noise_params = unpack_f16x2(i.noise_packed.x);
                [branch] if (noise_params.x > EPSILON)
                {
                    float2 noise_speed_offset = unpack_f16x2(i.noise_packed.y);
                    float2 noise_rg = unpack_f16x2(i.noise_packed.z);
                    float noise_b = f16tof32(i.noise_packed.w);
                    uint noise_mode = UNPACK_NOISE_MODE(packed_info);

                    int noise_octaves = (int)UNPACK_NOISE_OCTAVES(packed_info);
                    apply_noise_effect(accum_color, accum_alpha, msdf.opacity * opacity_mult, glyph_uv,
                        noise_speed_offset.y, _Time.y, noise_mode, noise_octaves,
                        noise_params.x, noise_params.y, noise_speed_offset.x,
                        float3(noise_rg.x, noise_rg.y, noise_b));
                }

                // Un-premultiply src before blend; otherwise perceptual modes
                // show alpha² artifacts on anti-aliased glyph edges.
                uint blend_mode = UNPACK_BLEND_MODE(packed_info);
                [branch] if (blend_mode > 0)
                {
                    float2 screen_uv = i.grabPos.xy / i.grabPos.w;
                    float3 bg = tex2D(_TextGrabTexture, screen_uv).rgb;
                    float3 src_straight = (accum_alpha > 1e-4)
                        ? accum_color / accum_alpha
                        : (float3)0;
                    float3 blended;
                    switch(blend_mode)
                    {
                        case TEXT_BLEND_MULTIPLY: blended = src_straight * bg; break;
                        case TEXT_BLEND_SCREEN: blended = 1.0 - (1.0 - src_straight) * (1.0 - bg); break;
                        case TEXT_BLEND_OVERLAY: blended = lerp(2.0 * src_straight * bg,
                                                               1.0 - 2.0 * (1.0 - src_straight) * (1.0 - bg),
                                                               step(0.5, bg)); break;
                        case TEXT_BLEND_ADD: blended = src_straight + bg; break;
                        case TEXT_BLEND_INVERT: blended = (1.0 - bg) * src_straight; break;
                        default: blended = src_straight; break;
                    }
                    return float4(lerp(bg, blended, accum_alpha), 1.0);
                }

                return float4(accum_color, accum_alpha);
            }

            ENDCG
        }
    }
}

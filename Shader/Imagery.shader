// UNITY_SHADER_NO_UPGRADE
Shader "GekikaraStore/dev/Imagery"
{
    Properties
    {
        [HideInInspector] shader_is_using_thry_editor("", Float) = 0
        [HideInInspector] shader_master_label("<b><i><color=#858585>I</color><color=#ACACAC>m</color><color=#D3D3D3>a</color><color=#FAFAFA>g</color><color=#D3D3D3>e</color><color=#ACACAC>r</color><color=#858585>y</color></i></b>", Float) = 0
        [HideInInspector] GeometryShader_Enabled ("", Float) = 1
        [ThryShaderOptimizerLockButton] _ShaderOptimizerEnabled ("", Int) = 0

        [HideInInspector] m_start_camera_setting ("Camera Settings--{button_help:{action:{type:URL,data:https://typography.aiczk.com/common/camera-settings/}}}", Float) = 0
            [Vector3] _CameraPosition ("Position", Vector) = (0, 0, 0, 0)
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

        // <<< AUTOGEN_IMAGE_LAYERS_BEGIN >>>
        //ifex isNotAnimated(_ImageUse0) && _ImageUse0 == 0
        [HideInInspector][ToggleUI] _ImageUse0 ("", Float) = 0
        [HideInInspector] m_start_image_pass0 (" --{reference_property:_ImageUse0,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace0 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex0 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture0 ("Image", 2D) = "white" {}
            [HDR] _ImageColor0 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition0 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation0 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale0 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot0 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook0 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols0 ("Columns", Int) = 1
                _ImageFlipbookRows0 ("Rows", Int) = 1
                _ImageFlipbookFrame0 ("Frame", Int) = 0
                _ImageFlipbookSpeed0 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook0 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey0 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey0 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold0 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering0 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey0 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter0 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress0 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount0 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger0 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade0 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin0 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance0 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation0 ("Rotation", Float) = 360
                _ImageShatterGravity0 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed0 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter0 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass0 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel0 ("Image 0", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse1) && _ImageUse1 == 0
        [HideInInspector][ToggleUI] _ImageUse1 ("", Float) = 0
        [HideInInspector] m_start_image_pass1 (" --{reference_property:_ImageUse1,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace1 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex1 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture1 ("Image", 2D) = "white" {}
            [HDR] _ImageColor1 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition1 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation1 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale1 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot1 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook1 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols1 ("Columns", Int) = 1
                _ImageFlipbookRows1 ("Rows", Int) = 1
                _ImageFlipbookFrame1 ("Frame", Int) = 0
                _ImageFlipbookSpeed1 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook1 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey1 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey1 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold1 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering1 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey1 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter1 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress1 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount1 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger1 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade1 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin1 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance1 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation1 ("Rotation", Float) = 360
                _ImageShatterGravity1 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed1 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter1 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass1 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel1 ("Image 1", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse2) && _ImageUse2 == 0
        [HideInInspector][ToggleUI] _ImageUse2 ("", Float) = 0
        [HideInInspector] m_start_image_pass2 (" --{reference_property:_ImageUse2,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace2 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex2 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture2 ("Image", 2D) = "white" {}
            [HDR] _ImageColor2 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition2 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation2 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale2 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot2 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook2 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols2 ("Columns", Int) = 1
                _ImageFlipbookRows2 ("Rows", Int) = 1
                _ImageFlipbookFrame2 ("Frame", Int) = 0
                _ImageFlipbookSpeed2 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook2 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey2 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey2 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold2 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering2 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey2 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter2 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress2 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount2 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger2 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade2 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin2 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance2 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation2 ("Rotation", Float) = 360
                _ImageShatterGravity2 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed2 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter2 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass2 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel2 ("Image 2", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse3) && _ImageUse3 == 0
        [HideInInspector][ToggleUI] _ImageUse3 ("", Float) = 0
        [HideInInspector] m_start_image_pass3 (" --{reference_property:_ImageUse3,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace3 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex3 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture3 ("Image", 2D) = "white" {}
            [HDR] _ImageColor3 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition3 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation3 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale3 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot3 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook3 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols3 ("Columns", Int) = 1
                _ImageFlipbookRows3 ("Rows", Int) = 1
                _ImageFlipbookFrame3 ("Frame", Int) = 0
                _ImageFlipbookSpeed3 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook3 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey3 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey3 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold3 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering3 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey3 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter3 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress3 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount3 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger3 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade3 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin3 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance3 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation3 ("Rotation", Float) = 360
                _ImageShatterGravity3 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed3 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter3 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass3 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel3 ("Image 3", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse4) && _ImageUse4 == 0
        [HideInInspector][ToggleUI] _ImageUse4 ("", Float) = 0
        [HideInInspector] m_start_image_pass4 (" --{reference_property:_ImageUse4,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace4 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex4 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture4 ("Image", 2D) = "white" {}
            [HDR] _ImageColor4 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition4 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation4 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale4 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot4 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook4 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols4 ("Columns", Int) = 1
                _ImageFlipbookRows4 ("Rows", Int) = 1
                _ImageFlipbookFrame4 ("Frame", Int) = 0
                _ImageFlipbookSpeed4 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook4 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey4 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey4 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold4 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering4 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey4 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter4 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress4 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount4 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger4 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade4 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin4 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance4 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation4 ("Rotation", Float) = 360
                _ImageShatterGravity4 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed4 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter4 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass4 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel4 ("Image 4", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse5) && _ImageUse5 == 0
        [HideInInspector][ToggleUI] _ImageUse5 ("", Float) = 0
        [HideInInspector] m_start_image_pass5 (" --{reference_property:_ImageUse5,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace5 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex5 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture5 ("Image", 2D) = "white" {}
            [HDR] _ImageColor5 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition5 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation5 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale5 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot5 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook5 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols5 ("Columns", Int) = 1
                _ImageFlipbookRows5 ("Rows", Int) = 1
                _ImageFlipbookFrame5 ("Frame", Int) = 0
                _ImageFlipbookSpeed5 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook5 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey5 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey5 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold5 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering5 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey5 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter5 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress5 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount5 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger5 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade5 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin5 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance5 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation5 ("Rotation", Float) = 360
                _ImageShatterGravity5 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed5 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter5 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass5 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel5 ("Image 5", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse6) && _ImageUse6 == 0
        [HideInInspector][ToggleUI] _ImageUse6 ("", Float) = 0
        [HideInInspector] m_start_image_pass6 (" --{reference_property:_ImageUse6,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace6 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex6 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture6 ("Image", 2D) = "white" {}
            [HDR] _ImageColor6 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition6 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation6 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale6 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot6 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook6 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols6 ("Columns", Int) = 1
                _ImageFlipbookRows6 ("Rows", Int) = 1
                _ImageFlipbookFrame6 ("Frame", Int) = 0
                _ImageFlipbookSpeed6 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook6 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey6 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey6 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold6 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering6 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey6 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter6 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress6 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount6 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger6 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade6 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin6 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance6 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation6 ("Rotation", Float) = 360
                _ImageShatterGravity6 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed6 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter6 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass6 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel6 ("Image 6", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse7) && _ImageUse7 == 0
        [HideInInspector][ToggleUI] _ImageUse7 ("", Float) = 0
        [HideInInspector] m_start_image_pass7 (" --{reference_property:_ImageUse7,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace7 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex7 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture7 ("Image", 2D) = "white" {}
            [HDR] _ImageColor7 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition7 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation7 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale7 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot7 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook7 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols7 ("Columns", Int) = 1
                _ImageFlipbookRows7 ("Rows", Int) = 1
                _ImageFlipbookFrame7 ("Frame", Int) = 0
                _ImageFlipbookSpeed7 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook7 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey7 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey7 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold7 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering7 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey7 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter7 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress7 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount7 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger7 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade7 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin7 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance7 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation7 ("Rotation", Float) = 360
                _ImageShatterGravity7 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed7 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter7 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass7 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel7 ("Image 7", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse8) && _ImageUse8 == 0
        [HideInInspector][ToggleUI] _ImageUse8 ("", Float) = 0
        [HideInInspector] m_start_image_pass8 (" --{reference_property:_ImageUse8,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace8 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex8 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture8 ("Image", 2D) = "white" {}
            [HDR] _ImageColor8 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition8 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation8 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale8 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot8 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook8 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols8 ("Columns", Int) = 1
                _ImageFlipbookRows8 ("Rows", Int) = 1
                _ImageFlipbookFrame8 ("Frame", Int) = 0
                _ImageFlipbookSpeed8 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook8 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey8 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey8 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold8 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering8 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey8 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter8 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress8 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount8 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger8 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade8 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin8 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance8 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation8 ("Rotation", Float) = 360
                _ImageShatterGravity8 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed8 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter8 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass8 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel8 ("Image 8", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse9) && _ImageUse9 == 0
        [HideInInspector][ToggleUI] _ImageUse9 ("", Float) = 0
        [HideInInspector] m_start_image_pass9 (" --{reference_property:_ImageUse9,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace9 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex9 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture9 ("Image", 2D) = "white" {}
            [HDR] _ImageColor9 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition9 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation9 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale9 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot9 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook9 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols9 ("Columns", Int) = 1
                _ImageFlipbookRows9 ("Rows", Int) = 1
                _ImageFlipbookFrame9 ("Frame", Int) = 0
                _ImageFlipbookSpeed9 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook9 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey9 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey9 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold9 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering9 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey9 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter9 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress9 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount9 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger9 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade9 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin9 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance9 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation9 ("Rotation", Float) = 360
                _ImageShatterGravity9 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed9 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter9 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass9 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel9 ("Image 9", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse10) && _ImageUse10 == 0
        [HideInInspector][ToggleUI] _ImageUse10 ("", Float) = 0
        [HideInInspector] m_start_image_pass10 (" --{reference_property:_ImageUse10,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace10 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex10 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture10 ("Image", 2D) = "white" {}
            [HDR] _ImageColor10 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition10 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation10 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale10 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot10 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook10 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols10 ("Columns", Int) = 1
                _ImageFlipbookRows10 ("Rows", Int) = 1
                _ImageFlipbookFrame10 ("Frame", Int) = 0
                _ImageFlipbookSpeed10 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook10 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey10 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey10 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold10 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering10 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey10 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter10 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress10 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount10 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger10 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade10 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin10 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance10 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation10 ("Rotation", Float) = 360
                _ImageShatterGravity10 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed10 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter10 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass10 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel10 ("Image 10", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse11) && _ImageUse11 == 0
        [HideInInspector][ToggleUI] _ImageUse11 ("", Float) = 0
        [HideInInspector] m_start_image_pass11 (" --{reference_property:_ImageUse11,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace11 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex11 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture11 ("Image", 2D) = "white" {}
            [HDR] _ImageColor11 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition11 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation11 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale11 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot11 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook11 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols11 ("Columns", Int) = 1
                _ImageFlipbookRows11 ("Rows", Int) = 1
                _ImageFlipbookFrame11 ("Frame", Int) = 0
                _ImageFlipbookSpeed11 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook11 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey11 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey11 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold11 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering11 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey11 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter11 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress11 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount11 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger11 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade11 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin11 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance11 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation11 ("Rotation", Float) = 360
                _ImageShatterGravity11 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed11 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter11 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass11 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel11 ("Image 11", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse12) && _ImageUse12 == 0
        [HideInInspector][ToggleUI] _ImageUse12 ("", Float) = 0
        [HideInInspector] m_start_image_pass12 (" --{reference_property:_ImageUse12,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace12 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex12 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture12 ("Image", 2D) = "white" {}
            [HDR] _ImageColor12 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition12 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation12 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale12 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot12 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook12 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols12 ("Columns", Int) = 1
                _ImageFlipbookRows12 ("Rows", Int) = 1
                _ImageFlipbookFrame12 ("Frame", Int) = 0
                _ImageFlipbookSpeed12 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook12 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey12 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey12 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold12 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering12 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey12 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter12 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress12 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount12 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger12 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade12 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin12 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance12 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation12 ("Rotation", Float) = 360
                _ImageShatterGravity12 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed12 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter12 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass12 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel12 ("Image 12", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse13) && _ImageUse13 == 0
        [HideInInspector][ToggleUI] _ImageUse13 ("", Float) = 0
        [HideInInspector] m_start_image_pass13 (" --{reference_property:_ImageUse13,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace13 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex13 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture13 ("Image", 2D) = "white" {}
            [HDR] _ImageColor13 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition13 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation13 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale13 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot13 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook13 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols13 ("Columns", Int) = 1
                _ImageFlipbookRows13 ("Rows", Int) = 1
                _ImageFlipbookFrame13 ("Frame", Int) = 0
                _ImageFlipbookSpeed13 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook13 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey13 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey13 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold13 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering13 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey13 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter13 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress13 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount13 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger13 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade13 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin13 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance13 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation13 ("Rotation", Float) = 360
                _ImageShatterGravity13 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed13 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter13 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass13 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel13 ("Image 13", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse14) && _ImageUse14 == 0
        [HideInInspector][ToggleUI] _ImageUse14 ("", Float) = 0
        [HideInInspector] m_start_image_pass14 (" --{reference_property:_ImageUse14,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace14 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex14 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture14 ("Image", 2D) = "white" {}
            [HDR] _ImageColor14 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition14 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation14 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale14 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot14 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook14 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols14 ("Columns", Int) = 1
                _ImageFlipbookRows14 ("Rows", Int) = 1
                _ImageFlipbookFrame14 ("Frame", Int) = 0
                _ImageFlipbookSpeed14 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook14 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey14 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey14 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold14 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering14 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey14 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter14 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress14 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount14 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger14 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade14 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin14 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance14 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation14 ("Rotation", Float) = 360
                _ImageShatterGravity14 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed14 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter14 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass14 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel14 ("Image 14", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse15) && _ImageUse15 == 0
        [HideInInspector][ToggleUI] _ImageUse15 ("", Float) = 0
        [HideInInspector] m_start_image_pass15 (" --{reference_property:_ImageUse15,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace15 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex15 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture15 ("Image", 2D) = "white" {}
            [HDR] _ImageColor15 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition15 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation15 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale15 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot15 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook15 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols15 ("Columns", Int) = 1
                _ImageFlipbookRows15 ("Rows", Int) = 1
                _ImageFlipbookFrame15 ("Frame", Int) = 0
                _ImageFlipbookSpeed15 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook15 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey15 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey15 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold15 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering15 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey15 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter15 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress15 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount15 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger15 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade15 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin15 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance15 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation15 ("Rotation", Float) = 360
                _ImageShatterGravity15 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed15 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter15 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass15 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel15 ("Image 15", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse16) && _ImageUse16 == 0
        [HideInInspector][ToggleUI] _ImageUse16 ("", Float) = 0
        [HideInInspector] m_start_image_pass16 (" --{reference_property:_ImageUse16,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace16 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex16 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture16 ("Image", 2D) = "white" {}
            [HDR] _ImageColor16 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition16 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation16 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale16 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot16 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook16 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols16 ("Columns", Int) = 1
                _ImageFlipbookRows16 ("Rows", Int) = 1
                _ImageFlipbookFrame16 ("Frame", Int) = 0
                _ImageFlipbookSpeed16 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook16 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey16 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey16 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold16 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering16 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey16 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter16 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress16 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount16 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger16 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade16 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin16 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance16 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation16 ("Rotation", Float) = 360
                _ImageShatterGravity16 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed16 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter16 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass16 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel16 ("Image 16", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse17) && _ImageUse17 == 0
        [HideInInspector][ToggleUI] _ImageUse17 ("", Float) = 0
        [HideInInspector] m_start_image_pass17 (" --{reference_property:_ImageUse17,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace17 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex17 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture17 ("Image", 2D) = "white" {}
            [HDR] _ImageColor17 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition17 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation17 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale17 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot17 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook17 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols17 ("Columns", Int) = 1
                _ImageFlipbookRows17 ("Rows", Int) = 1
                _ImageFlipbookFrame17 ("Frame", Int) = 0
                _ImageFlipbookSpeed17 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook17 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey17 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey17 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold17 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering17 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey17 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter17 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress17 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount17 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger17 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade17 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin17 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance17 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation17 ("Rotation", Float) = 360
                _ImageShatterGravity17 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed17 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter17 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass17 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel17 ("Image 17", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse18) && _ImageUse18 == 0
        [HideInInspector][ToggleUI] _ImageUse18 ("", Float) = 0
        [HideInInspector] m_start_image_pass18 (" --{reference_property:_ImageUse18,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace18 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex18 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture18 ("Image", 2D) = "white" {}
            [HDR] _ImageColor18 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition18 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation18 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale18 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot18 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook18 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols18 ("Columns", Int) = 1
                _ImageFlipbookRows18 ("Rows", Int) = 1
                _ImageFlipbookFrame18 ("Frame", Int) = 0
                _ImageFlipbookSpeed18 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook18 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey18 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey18 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold18 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering18 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey18 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter18 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress18 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount18 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger18 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade18 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin18 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance18 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation18 ("Rotation", Float) = 360
                _ImageShatterGravity18 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed18 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter18 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass18 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel18 ("Image 18", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse19) && _ImageUse19 == 0
        [HideInInspector][ToggleUI] _ImageUse19 ("", Float) = 0
        [HideInInspector] m_start_image_pass19 (" --{reference_property:_ImageUse19,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace19 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex19 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture19 ("Image", 2D) = "white" {}
            [HDR] _ImageColor19 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition19 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation19 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale19 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot19 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook19 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols19 ("Columns", Int) = 1
                _ImageFlipbookRows19 ("Rows", Int) = 1
                _ImageFlipbookFrame19 ("Frame", Int) = 0
                _ImageFlipbookSpeed19 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook19 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey19 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey19 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold19 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering19 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey19 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter19 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress19 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount19 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger19 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade19 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin19 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance19 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation19 ("Rotation", Float) = 360
                _ImageShatterGravity19 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed19 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter19 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass19 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel19 ("Image 19", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse20) && _ImageUse20 == 0
        [HideInInspector][ToggleUI] _ImageUse20 ("", Float) = 0
        [HideInInspector] m_start_image_pass20 (" --{reference_property:_ImageUse20,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace20 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex20 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture20 ("Image", 2D) = "white" {}
            [HDR] _ImageColor20 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition20 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation20 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale20 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot20 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook20 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols20 ("Columns", Int) = 1
                _ImageFlipbookRows20 ("Rows", Int) = 1
                _ImageFlipbookFrame20 ("Frame", Int) = 0
                _ImageFlipbookSpeed20 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook20 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey20 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey20 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold20 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering20 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey20 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter20 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress20 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount20 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger20 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade20 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin20 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance20 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation20 ("Rotation", Float) = 360
                _ImageShatterGravity20 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed20 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter20 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass20 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel20 ("Image 20", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse21) && _ImageUse21 == 0
        [HideInInspector][ToggleUI] _ImageUse21 ("", Float) = 0
        [HideInInspector] m_start_image_pass21 (" --{reference_property:_ImageUse21,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace21 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex21 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture21 ("Image", 2D) = "white" {}
            [HDR] _ImageColor21 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition21 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation21 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale21 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot21 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook21 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols21 ("Columns", Int) = 1
                _ImageFlipbookRows21 ("Rows", Int) = 1
                _ImageFlipbookFrame21 ("Frame", Int) = 0
                _ImageFlipbookSpeed21 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook21 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey21 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey21 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold21 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering21 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey21 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter21 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress21 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount21 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger21 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade21 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin21 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance21 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation21 ("Rotation", Float) = 360
                _ImageShatterGravity21 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed21 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter21 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass21 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel21 ("Image 21", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse22) && _ImageUse22 == 0
        [HideInInspector][ToggleUI] _ImageUse22 ("", Float) = 0
        [HideInInspector] m_start_image_pass22 (" --{reference_property:_ImageUse22,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace22 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex22 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture22 ("Image", 2D) = "white" {}
            [HDR] _ImageColor22 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition22 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation22 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale22 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot22 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook22 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols22 ("Columns", Int) = 1
                _ImageFlipbookRows22 ("Rows", Int) = 1
                _ImageFlipbookFrame22 ("Frame", Int) = 0
                _ImageFlipbookSpeed22 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook22 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey22 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey22 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold22 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering22 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey22 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter22 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress22 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount22 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger22 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade22 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin22 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance22 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation22 ("Rotation", Float) = 360
                _ImageShatterGravity22 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed22 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter22 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass22 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel22 ("Image 22", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse23) && _ImageUse23 == 0
        [HideInInspector][ToggleUI] _ImageUse23 ("", Float) = 0
        [HideInInspector] m_start_image_pass23 (" --{reference_property:_ImageUse23,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace23 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex23 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture23 ("Image", 2D) = "white" {}
            [HDR] _ImageColor23 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition23 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation23 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale23 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot23 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook23 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols23 ("Columns", Int) = 1
                _ImageFlipbookRows23 ("Rows", Int) = 1
                _ImageFlipbookFrame23 ("Frame", Int) = 0
                _ImageFlipbookSpeed23 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook23 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey23 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey23 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold23 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering23 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey23 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter23 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress23 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount23 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger23 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade23 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin23 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance23 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation23 ("Rotation", Float) = 360
                _ImageShatterGravity23 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed23 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter23 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass23 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel23 ("Image 23", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse24) && _ImageUse24 == 0
        [HideInInspector][ToggleUI] _ImageUse24 ("", Float) = 0
        [HideInInspector] m_start_image_pass24 (" --{reference_property:_ImageUse24,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace24 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex24 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture24 ("Image", 2D) = "white" {}
            [HDR] _ImageColor24 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition24 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation24 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale24 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot24 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook24 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols24 ("Columns", Int) = 1
                _ImageFlipbookRows24 ("Rows", Int) = 1
                _ImageFlipbookFrame24 ("Frame", Int) = 0
                _ImageFlipbookSpeed24 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook24 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey24 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey24 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold24 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering24 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey24 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter24 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress24 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount24 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger24 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade24 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin24 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance24 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation24 ("Rotation", Float) = 360
                _ImageShatterGravity24 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed24 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter24 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass24 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel24 ("Image 24", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse25) && _ImageUse25 == 0
        [HideInInspector][ToggleUI] _ImageUse25 ("", Float) = 0
        [HideInInspector] m_start_image_pass25 (" --{reference_property:_ImageUse25,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace25 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex25 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture25 ("Image", 2D) = "white" {}
            [HDR] _ImageColor25 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition25 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation25 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale25 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot25 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook25 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols25 ("Columns", Int) = 1
                _ImageFlipbookRows25 ("Rows", Int) = 1
                _ImageFlipbookFrame25 ("Frame", Int) = 0
                _ImageFlipbookSpeed25 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook25 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey25 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey25 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold25 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering25 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey25 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter25 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress25 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount25 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger25 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade25 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin25 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance25 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation25 ("Rotation", Float) = 360
                _ImageShatterGravity25 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed25 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter25 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass25 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel25 ("Image 25", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse26) && _ImageUse26 == 0
        [HideInInspector][ToggleUI] _ImageUse26 ("", Float) = 0
        [HideInInspector] m_start_image_pass26 (" --{reference_property:_ImageUse26,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace26 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex26 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture26 ("Image", 2D) = "white" {}
            [HDR] _ImageColor26 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition26 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation26 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale26 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot26 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook26 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols26 ("Columns", Int) = 1
                _ImageFlipbookRows26 ("Rows", Int) = 1
                _ImageFlipbookFrame26 ("Frame", Int) = 0
                _ImageFlipbookSpeed26 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook26 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey26 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey26 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold26 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering26 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey26 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter26 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress26 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount26 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger26 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade26 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin26 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance26 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation26 ("Rotation", Float) = 360
                _ImageShatterGravity26 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed26 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter26 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass26 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel26 ("Image 26", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse27) && _ImageUse27 == 0
        [HideInInspector][ToggleUI] _ImageUse27 ("", Float) = 0
        [HideInInspector] m_start_image_pass27 (" --{reference_property:_ImageUse27,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace27 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex27 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture27 ("Image", 2D) = "white" {}
            [HDR] _ImageColor27 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition27 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation27 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale27 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot27 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook27 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols27 ("Columns", Int) = 1
                _ImageFlipbookRows27 ("Rows", Int) = 1
                _ImageFlipbookFrame27 ("Frame", Int) = 0
                _ImageFlipbookSpeed27 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook27 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey27 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey27 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold27 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering27 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey27 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter27 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress27 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount27 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger27 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade27 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin27 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance27 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation27 ("Rotation", Float) = 360
                _ImageShatterGravity27 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed27 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter27 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass27 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel27 ("Image 27", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse28) && _ImageUse28 == 0
        [HideInInspector][ToggleUI] _ImageUse28 ("", Float) = 0
        [HideInInspector] m_start_image_pass28 (" --{reference_property:_ImageUse28,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace28 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex28 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture28 ("Image", 2D) = "white" {}
            [HDR] _ImageColor28 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition28 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation28 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale28 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot28 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook28 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols28 ("Columns", Int) = 1
                _ImageFlipbookRows28 ("Rows", Int) = 1
                _ImageFlipbookFrame28 ("Frame", Int) = 0
                _ImageFlipbookSpeed28 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook28 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey28 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey28 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold28 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering28 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey28 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter28 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress28 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount28 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger28 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade28 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin28 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance28 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation28 ("Rotation", Float) = 360
                _ImageShatterGravity28 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed28 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter28 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass28 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel28 ("Image 28", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse29) && _ImageUse29 == 0
        [HideInInspector][ToggleUI] _ImageUse29 ("", Float) = 0
        [HideInInspector] m_start_image_pass29 (" --{reference_property:_ImageUse29,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace29 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex29 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture29 ("Image", 2D) = "white" {}
            [HDR] _ImageColor29 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition29 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation29 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale29 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot29 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook29 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols29 ("Columns", Int) = 1
                _ImageFlipbookRows29 ("Rows", Int) = 1
                _ImageFlipbookFrame29 ("Frame", Int) = 0
                _ImageFlipbookSpeed29 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook29 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey29 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey29 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold29 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering29 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey29 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter29 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress29 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount29 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger29 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade29 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin29 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance29 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation29 ("Rotation", Float) = 360
                _ImageShatterGravity29 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed29 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter29 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass29 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel29 ("Image 29", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse30) && _ImageUse30 == 0
        [HideInInspector][ToggleUI] _ImageUse30 ("", Float) = 0
        [HideInInspector] m_start_image_pass30 (" --{reference_property:_ImageUse30,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace30 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex30 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture30 ("Image", 2D) = "white" {}
            [HDR] _ImageColor30 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition30 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation30 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale30 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot30 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook30 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols30 ("Columns", Int) = 1
                _ImageFlipbookRows30 ("Rows", Int) = 1
                _ImageFlipbookFrame30 ("Frame", Int) = 0
                _ImageFlipbookSpeed30 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook30 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey30 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey30 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold30 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering30 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey30 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter30 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress30 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount30 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger30 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade30 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin30 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance30 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation30 ("Rotation", Float) = 360
                _ImageShatterGravity30 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed30 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter30 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass30 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel30 ("Image 30", Int) = 0
        //endex

        //ifex isNotAnimated(_ImageUse31) && _ImageUse31 == 0
        [HideInInspector][ToggleUI] _ImageUse31 ("", Float) = 0
        [HideInInspector] m_start_image_pass31 (" --{reference_property:_ImageUse31,button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/}}}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace31 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex31 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture31 ("Image", 2D) = "white" {}
            [HDR] _ImageColor31 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition31 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation31 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale31 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot31 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook31 ("Flipbook--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/flipbook/}}}", Float) = 0
                _ImageFlipbookCols31 ("Columns", Int) = 1
                _ImageFlipbookRows31 ("Rows", Int) = 1
                _ImageFlipbookFrame31 ("Frame", Int) = 0
                _ImageFlipbookSpeed31 ("Speed (FPS)", Float) = 0
            [HideInInspector] m_end_flipbook31 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey31 ("Chroma Key--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/chroma-key/}}}", Float) = 0
                _ImageChromaKey31 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold31 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering31 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey31 ("Chroma Key", Float) = 0
            [HideInInspector] m_start_shatter31 ("Shatter--{button_help:{action:{type:URL,data:https://typography.aiczk.com/imagery/shatter/}}}", Float) = 0
                _ImageShatterProgress31 ("Progress", Range(0, 1)) = 0
                [IntRange] _ImageShatterShardCount31 ("Shard Count", Range(2, 64)) = 32
                _ImageShatterStagger31 ("Stagger", Range(0, 1)) = 0
                _ImageShatterFade31 ("Fade", Range(0, 1)) = 1
                [Vector2] _ImageShatterOrigin31 ("Origin", Vector) = (0.5, 0.5, 0, 0)
                [Vector3] _ImageShatterDistance31 ("Distance", Vector) = (0.75, 0.75, 0.75, 0)
                _ImageShatterRotation31 ("Rotation", Float) = 360
                _ImageShatterGravity31 ("Gravity", Float) = 0
                [IntRange] _ImageShatterSeed31 ("Seed", Range(0, 255)) = 0
            [HideInInspector] m_end_shatter31 ("Shatter", Float) = 0
        [HideInInspector] m_end_image_pass31 ("", Float) = 0
        [TypographyDynamicThryLabel] _ImageLabel31 ("Image 31", Int) = 0
        //endex
        // <<< AUTOGEN_IMAGE_LAYERS_END >>>


        [HideInInspector] m_start_rendering_settings ("Rendering Settings--{button_help:{action:{type:URL,data:https://typography.aiczk.com/common/rendering-settings/}}}", Float) = 0
            [Enum(UnityEngine.Rendering.CullMode)] _Cull ("Cull", Float) = 2
            [Enum(UnityEngine.Rendering.CompareFunction)] _ZTest ("ZTest", Float) = 4
            [Enum(UnityEngine.Rendering.BlendMode)] _SourceBlend ("Source Blend", Float) = 1
            [Enum(UnityEngine.Rendering.BlendMode)] _DestinationBlend ("Destination Blend", Float) = 10
            [Enum(Off, 0, On, 1)] _ZWrite ("ZWrite", Int) = 0
            _AlphaCutoff ("Alpha Cutoff", Range(0, 1)) = 0.0001
            _FadeDistance ("Fade Distance", Float) = 200

            [HideInInspector] m_start_stencil_settings ("Stencil--{button_help:{action:{type:URL,data:https://typography.aiczk.com/common/stencil/}}}", Float) = 0
                [IntRange] _ImageStencilRef ("Reference", Range(0, 255)) = 0
                [IntRange] _ImageStencilReadMask ("Read Mask", Range(0, 255)) = 255
                [IntRange] _ImageStencilWriteMask ("Write Mask", Range(0, 255)) = 255
                [Enum(UnityEngine.Rendering.CompareFunction)] _ImageStencilComp ("Compare", Float) = 8
                [Enum(UnityEngine.Rendering.StencilOp)] _ImageStencilPass ("Pass", Float) = 0
                [Enum(UnityEngine.Rendering.StencilOp)] _ImageStencilFail ("Fail", Float) = 0
                [Enum(UnityEngine.Rendering.StencilOp)] _ImageStencilZFail ("ZFail", Float) = 0
            [HideInInspector] m_end_stencil_settings ("Stencil", Float) = 0
        [HideInInspector] m_end_rendering_settings ("Rendering Settings", Float) = 0

    }

    CustomEditor "Thry.ShaderEditor"

    SubShader
    {
        Tags
        {
            "RenderType" = "Transparent"
            "Queue" = "Transparent"
            "IsEmissive" = "true"
            "DisableBatching" = "true"
            "ForceNoShadowCasting" = "true"
            "IgnoreProjector" = "true"
            "PreviewType" = "Plane"
            "VRCFallback" = "Hidden"
        }

        ZWrite [_ZWrite]
        Cull [_Cull]
        ZTest [_ZTest]
        Blend [_SourceBlend] [_DestinationBlend]

        Pass
        {
            Name "Image"

            Stencil
            {
                Ref [_ImageStencilRef]
                ReadMask [_ImageStencilReadMask]
                WriteMask [_ImageStencilWriteMask]
                Comp [_ImageStencilComp]
                Pass [_ImageStencilPass]
                Fail [_ImageStencilFail]
                ZFail [_ImageStencilZFail]
            }

            CGPROGRAM
            #pragma vertex vert
            #pragma geometry geom
            #pragma require geometry
            #pragma fragment frag
            #pragma target 4.5
            #pragma multi_compile_instancing
            #pragma fragmentoption ARB_precision_hint_fastest
            #pragma skip_variants DYNAMICLIGHTMAP_ON LIGHTMAP_ON LIGHTMAP_SHADOW_MIXING DIRLIGHTMAP_COMBINED SHADOWS_SHADOWMASK

            #include "UnityCG.cginc"

            // One variable per line — Thry's Lock In Optimizer rewrites comma-separated decls into invalid HLSL.
            float4 _CameraPosition;
            float4 _CameraRotation;
            float _CameraFOV;
            float _VRScreenDistance;
            float _FadeDistance;
            float _AlphaCutoff;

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
            #include "Include/LayerMacros.hlsl"

            #define IMAGE_SHATTER_MAX_SHARDS 64
            #define IMAGE_SHATTER_MAX_CANDIDATES 16
            #define IMAGE_SHATTER_SHARD_ID_MASK 0x3fu
            #define IMAGE_SHATTER_CANDIDATE_COUNT_SHIFT 6u
            #define IMAGE_SHATTER_INTACT_META 0x800u
            #define IMAGE_SHATTER_ALPHA_SHIFT 12u
            #define IMAGE_SHATTER_ALPHA_MASK 0xffffu
            #define IMAGE_SHATTER_SEED_SHIFT 21u
            #define IMAGE_SHATTER_SEED_MASK 0xffu
            #define IMAGE_SHATTER_GRID_TRIANGLES 32u
            #define IMAGE_SHATTER_PATTERN_JITTER 0.5

            struct ImageShatterSettings
            {
                float progress;
                float shard_count;
                float4 origin;
                float3 distance;
                float rotation;
                float gravity;
                float stagger;
                float fade;
                float seed;
            };

            struct ImageShatterMotion
            {
                float3 axis;
                float sine;
                float cosine;
                float3 displacement;
                float alpha;
                float3 pivot;
            };

            inline uint image_shatter_pcg_next(inout uint state)
            {
                state = state * 747796405u + 2891336453u;
                uint word = ((state >> ((state >> 28u) + 4u)) ^ state) * 277803737u;
                return (word >> 22u) ^ word;
            }

            inline float image_shatter_pcg_float(inout uint state)
            {
                return (float)(image_shatter_pcg_next(state) >> 8u) * (1.0 / 16777216.0);
            }

            inline uint image_shatter_random_state(int shard_id, uint stream, int effect_seed)
            {
                return (uint)shard_id * 0x9e3779b9u
                     + (uint)effect_seed * 0x85ebca6bu
                     + stream * 0xc2b2ae35u;
            }

            inline float2 image_shatter_seed(int shard_id, int effect_seed)
            {
                float index = (float)shard_id + (float)effect_seed * 37.0;
                float2 sequence = frac(0.5 + (index + 1.0) * float2(0.754877666, 0.569840296));
                uint random_state = image_shatter_random_state(shard_id, 0u, effect_seed);
                float jitter_x = image_shatter_pcg_float(random_state);
                float jitter_y = image_shatter_pcg_float(random_state);
                float2 jitter = (float2(jitter_x, jitter_y) - 0.5)
                    * IMAGE_SHATTER_PATTERN_JITTER;
                return saturate(sequence + jitter);
            }

            inline float3 image_shatter_rotate_axis_angle(
                float3 value,
                float3 axis,
                float sine,
                float cosine)
            {
                return value * cosine
                     + cross(axis, value) * sine
                     + axis * dot(axis, value) * (1.0 - cosine);
            }

            inline uint image_shatter_pack_candidate_ids(int a, int b, int c, int d)
            {
                return ((uint)a & 0xffu)
                     | (((uint)b & 0xffu) << 8u)
                     | (((uint)c & 0xffu) << 16u)
                     | (((uint)d & 0xffu) << 24u);
            }

            inline int image_shatter_unpack_candidate_id(uint4 packed_ids, int index)
            {
                uint packed = packed_ids[index >> 2];
                return (int)((packed >> ((index & 3) * 8)) & 0xffu);
            }

            inline int image_shatter_nearest(
                float2 uv,
                int shard_count,
                int effect_seed,
                out float2 seed,
                out float distance_squared)
            {
                int nearest = 0;
                seed = image_shatter_seed(0, effect_seed);
                float2 first_delta = uv - seed;
                distance_squared = dot(first_delta, first_delta);

                [loop]
                for (int i = 1; i < IMAGE_SHATTER_MAX_SHARDS; i++)
                {
                    if (i >= shard_count)
                        break;

                    float2 candidate = image_shatter_seed(i, effect_seed);
                    float2 candidate_delta = uv - candidate;
                    float candidate_distance_squared = dot(candidate_delta, candidate_delta);
                    if (candidate_distance_squared < distance_squared)
                    {
                        distance_squared = candidate_distance_squared;
                        nearest = i;
                        seed = candidate;
                    }
                }

                return nearest;
            }

            inline ImageShatterMotion image_shatter_evaluate(
                int shard_id,
                float2 seed_uv,
                int effect_seed,
                ImageShatterSettings settings)
            {
                uint random_state = image_shatter_random_state(shard_id, 1u, effect_seed);
                float2 radial = seed_uv - settings.origin.xy;
                float radial_length = length(radial);
                float2 direction = radial_length > 0.0001
                    ? radial / radial_length
                    : float2(0.0, 1.0);

                float stagger = saturate(settings.stagger) * SHATTER_STAGGER_MAX;
                float delay = image_shatter_pcg_float(random_state) * stagger;
                float progress = saturate(
                    (settings.progress - delay)
                    / max(1.0 - stagger, 0.0001));
                float remaining = 1.0 - progress;
                float burst = 1.0 - remaining * remaining * remaining;

                float axis_x = image_shatter_pcg_float(random_state);
                float axis_y = image_shatter_pcg_float(random_state);
                float axis_z = image_shatter_pcg_float(random_state);
                float3 random_axis = normalize(float3(axis_x, axis_y, axis_z) * 2.0 - 1.0);
                float signed_rotation = (image_shatter_pcg_float(random_state) * 2.0 - 1.0)
                                      * radians(settings.rotation) * burst;
                float distance_variation = lerp(0.7, 1.3, image_shatter_pcg_float(random_state));
                float depth_direction = image_shatter_pcg_float(random_state) * 2.0 - 1.0;
                float3 displacement = float3(direction, depth_direction)
                    * settings.distance
                    * distance_variation
                    * burst;
                displacement.y -= settings.gravity * progress * progress;

                ImageShatterMotion motion = (ImageShatterMotion)0;
                motion.axis = random_axis;
                sincos(signed_rotation, motion.sine, motion.cosine);
                motion.displacement = displacement;
                float fade_progress = settings.fade > 0.0
                    ? saturate((progress - (1.0 - settings.fade)) / settings.fade)
                    : 0.0;
                motion.alpha = 1.0 - fade_progress;
                motion.pivot = float3(seed_uv - 0.5, 0.0);
                return motion;
            }


            struct ImageLayer
            {
                float use;
                float4 color;
                float4 position, rotation, scale, pivot;
                int world_space, root_index;
                int flipbook_cols, flipbook_rows, flipbook_frame;
                float flipbook_speed;
                float4 texture_st;
                float4 chroma_key;
                float chroma_threshold, chroma_feathering;
                ImageShatterSettings shatter;
            };

            #include "Include/ImageLayerBindings.hlsl"

            struct appdata_image
            {
                float4 vertex : POSITION;
                uint vid : SV_VertexID;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            struct image_v2g
            {
                float4 vertex : SV_POSITION;
                float2 cell_uv : TEXCOORD0;
                nointerpolation uint image_id : TEXCOORD1;
                UNITY_VERTEX_INPUT_INSTANCE_ID
                UNITY_VERTEX_OUTPUT_STEREO
            };

            struct v2f
            {
                float4 vertex : SV_POSITION;
                float2 image_uv : TEXCOORD0;
                nointerpolation uint2 color_packed : TEXCOORD1;
                nointerpolation uint fade_id : TEXCOORD2;
                nointerpolation uint2 chroma_packed : TEXCOORD3;
                nointerpolation uint chroma_extra : TEXCOORD4;
                float2 cell_uv : TEXCOORD5;
                nointerpolation uint4 candidate_ids : TEXCOORD6;
                nointerpolation uint shard_meta : TEXCOORD7;
                UNITY_VERTEX_OUTPUT_STEREO
            };

            inline float2 flipbook_uv(float2 uv, int cols, int rows, float tile)
            {
                cols = max(cols, 1);
                rows = max(rows, 1);
                float total = (float)(cols * rows);
                tile = floor(tile - total * floor(tile / total));
                float col = tile - cols * floor(tile / cols);
                float row = rows - 1.0 - floor(tile / cols);
                return (uv + float2(col, row)) / float2(cols, rows);
            }

            inline ImageLayer load_image_layer_by_id(uint image_id)
            {
                ImageLayer L = (ImageLayer)0;
                [forcecase] switch(image_id)
                {
                    // <<< AUTOGEN_IMAGE_DISPATCH_BEGIN >>>
                    //ifex isNotAnimated(_ImageUse0) && _ImageUse0 == 0
                    DISPATCH_IMAGE_LAYER_CASE(0)
                    //endex
                    //ifex isNotAnimated(_ImageUse1) && _ImageUse1 == 0
                    DISPATCH_IMAGE_LAYER_CASE(1)
                    //endex
                    //ifex isNotAnimated(_ImageUse2) && _ImageUse2 == 0
                    DISPATCH_IMAGE_LAYER_CASE(2)
                    //endex
                    //ifex isNotAnimated(_ImageUse3) && _ImageUse3 == 0
                    DISPATCH_IMAGE_LAYER_CASE(3)
                    //endex
                    //ifex isNotAnimated(_ImageUse4) && _ImageUse4 == 0
                    DISPATCH_IMAGE_LAYER_CASE(4)
                    //endex
                    //ifex isNotAnimated(_ImageUse5) && _ImageUse5 == 0
                    DISPATCH_IMAGE_LAYER_CASE(5)
                    //endex
                    //ifex isNotAnimated(_ImageUse6) && _ImageUse6 == 0
                    DISPATCH_IMAGE_LAYER_CASE(6)
                    //endex
                    //ifex isNotAnimated(_ImageUse7) && _ImageUse7 == 0
                    DISPATCH_IMAGE_LAYER_CASE(7)
                    //endex
                    //ifex isNotAnimated(_ImageUse8) && _ImageUse8 == 0
                    DISPATCH_IMAGE_LAYER_CASE(8)
                    //endex
                    //ifex isNotAnimated(_ImageUse9) && _ImageUse9 == 0
                    DISPATCH_IMAGE_LAYER_CASE(9)
                    //endex
                    //ifex isNotAnimated(_ImageUse10) && _ImageUse10 == 0
                    DISPATCH_IMAGE_LAYER_CASE(10)
                    //endex
                    //ifex isNotAnimated(_ImageUse11) && _ImageUse11 == 0
                    DISPATCH_IMAGE_LAYER_CASE(11)
                    //endex
                    //ifex isNotAnimated(_ImageUse12) && _ImageUse12 == 0
                    DISPATCH_IMAGE_LAYER_CASE(12)
                    //endex
                    //ifex isNotAnimated(_ImageUse13) && _ImageUse13 == 0
                    DISPATCH_IMAGE_LAYER_CASE(13)
                    //endex
                    //ifex isNotAnimated(_ImageUse14) && _ImageUse14 == 0
                    DISPATCH_IMAGE_LAYER_CASE(14)
                    //endex
                    //ifex isNotAnimated(_ImageUse15) && _ImageUse15 == 0
                    DISPATCH_IMAGE_LAYER_CASE(15)
                    //endex
                    //ifex isNotAnimated(_ImageUse16) && _ImageUse16 == 0
                    DISPATCH_IMAGE_LAYER_CASE(16)
                    //endex
                    //ifex isNotAnimated(_ImageUse17) && _ImageUse17 == 0
                    DISPATCH_IMAGE_LAYER_CASE(17)
                    //endex
                    //ifex isNotAnimated(_ImageUse18) && _ImageUse18 == 0
                    DISPATCH_IMAGE_LAYER_CASE(18)
                    //endex
                    //ifex isNotAnimated(_ImageUse19) && _ImageUse19 == 0
                    DISPATCH_IMAGE_LAYER_CASE(19)
                    //endex
                    //ifex isNotAnimated(_ImageUse20) && _ImageUse20 == 0
                    DISPATCH_IMAGE_LAYER_CASE(20)
                    //endex
                    //ifex isNotAnimated(_ImageUse21) && _ImageUse21 == 0
                    DISPATCH_IMAGE_LAYER_CASE(21)
                    //endex
                    //ifex isNotAnimated(_ImageUse22) && _ImageUse22 == 0
                    DISPATCH_IMAGE_LAYER_CASE(22)
                    //endex
                    //ifex isNotAnimated(_ImageUse23) && _ImageUse23 == 0
                    DISPATCH_IMAGE_LAYER_CASE(23)
                    //endex
                    //ifex isNotAnimated(_ImageUse24) && _ImageUse24 == 0
                    DISPATCH_IMAGE_LAYER_CASE(24)
                    //endex
                    //ifex isNotAnimated(_ImageUse25) && _ImageUse25 == 0
                    DISPATCH_IMAGE_LAYER_CASE(25)
                    //endex
                    //ifex isNotAnimated(_ImageUse26) && _ImageUse26 == 0
                    DISPATCH_IMAGE_LAYER_CASE(26)
                    //endex
                    //ifex isNotAnimated(_ImageUse27) && _ImageUse27 == 0
                    DISPATCH_IMAGE_LAYER_CASE(27)
                    //endex
                    //ifex isNotAnimated(_ImageUse28) && _ImageUse28 == 0
                    DISPATCH_IMAGE_LAYER_CASE(28)
                    //endex
                    //ifex isNotAnimated(_ImageUse29) && _ImageUse29 == 0
                    DISPATCH_IMAGE_LAYER_CASE(29)
                    //endex
                    //ifex isNotAnimated(_ImageUse30) && _ImageUse30 == 0
                    DISPATCH_IMAGE_LAYER_CASE(30)
                    //endex
                    //ifex isNotAnimated(_ImageUse31) && _ImageUse31 == 0
                    DISPATCH_IMAGE_LAYER_CASE(31)
                    //endex
                    // <<< AUTOGEN_IMAGE_DISPATCH_END >>>
                    default: break;
                }
                return L;
            }

            inline float4 project_image_position(
                float3 normalized_local,
                ImageLayer L,
                float3x3 rs,
                float3 pivot,
                float3 translation,
                float3x3 root_mat,
                float3 root_pos,
                float3 cam_pos,
                float3x3 cam_rot_inv,
                float tan_half_fov,
                float aspect)
            {
                float3 local_pos = normalized_local * (IMAGE_QUAD_HALF * 2.0);
                float3 world_pos = mul(rs, local_pos - pivot) + translation;
                world_pos = apply_root_transform(world_pos, L.root_index, root_mat, root_pos);
                float4 pos = (float4)0;
                if (L.world_space == 1)
                    pos = project_world_space(mul(unity_ObjectToWorld, float4(world_pos, 1.0)).xyz);
                else
                    pos = project_custom_camera(
                        world_pos,
                        cam_pos,
                        cam_rot_inv,
                        tan_half_fov,
                        aspect,
                        _VRScreenDistance);
                return pos;
            }

            image_v2g vert(appdata_image v)
            {
                image_v2g o = (image_v2g)0;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
                UNITY_TRANSFER_INSTANCE_ID(v, o);
                o.vertex = v.vertex;
                o.cell_uv = v.vertex.xy + 0.5;
                o.image_id = v.vid / 25u;
                return o;
            }

            [maxvertexcount(48)]
            void geom(
                triangle image_v2g input[3],
                uint primitive_id : SV_PrimitiveID,
                inout TriangleStream<v2f> stream)
            {
                UNITY_SETUP_INSTANCE_ID(input[0]);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input[0]);

                uint image_id = input[0].image_id;
                ImageLayer L = load_image_layer_by_id(image_id);
                if (L.use < 0.5)
                    return;

                bool intact = L.shatter.progress <= 0.0;
                if (!intact && L.shatter.progress >= 1.0 && L.shatter.fade > 0.0)
                    return;

                uint local_primitive_id = primitive_id & (IMAGE_SHATTER_GRID_TRIANGLES - 1u);
                if (intact && local_primitive_id != 0u)
                    return;

                float3 cam_pos = _CameraPosition.xyz * CM_TO_METER_SCALE;
                float3x3 cam_rot_inv = transpose(
                    rotation_matrix(_CameraRotation.xyz * DEG2_RAD));
                float tan_half_fov = tan(_CameraFOV * DEG2_RAD * 0.5);
                #if defined(USING_STEREO_MATRICES)
                    float aspect = VR_SCREEN_ASPECT;
                #else
                    float aspect = get_screen_aspect();
                #endif

                float3 translation = L.position.xyz * CM_TO_METER_SCALE;
                float3 pivot = L.pivot.xyz * PIVOT_SCALE_IMAGE;
                float3 rotation_radians = L.rotation.xyz * DEG2_RAD;
                float3x3 rot = has_rotation_radians(rotation_radians)
                    ? rotation_matrix(rotation_radians)
                    : IDENTITY_MATRIX3;
                float3x3 rs = build_rotation_scale_matrix(rot, L.scale.xyz);

                float3x3 root_mat;
                float3 root_pos;
                GET_ROOT_TRANSFORM(L.root_index, root_mat, root_pos)

                float fade_max = max(_FadeDistance, 1.0 + EPSILON);
                float dist = distance(
                    get_camera_position(),
                    mul(unity_ObjectToWorld, float4(0, 0, 0, 1)).xyz);
                float layer_fade = saturate(
                    1.0 - (dist - 1.0) / (fade_max - 1.0));

                v2f base_output = (v2f)0;
                base_output.color_packed = pack_f16x4(L.color);
                base_output.fade_id = f32tof16(layer_fade)
                    | ((image_id & 0x1Fu) << 16);
                base_output.chroma_packed = uint2(
                    pack_f16x2(L.chroma_key.r, L.chroma_key.g),
                    pack_f16x2(L.chroma_key.b, L.chroma_threshold));
                base_output.chroma_extra = f32tof16(L.chroma_feathering);
                base_output.shard_meta = IMAGE_SHATTER_INTACT_META;

                float tile = _Time.y * L.flipbook_speed + L.flipbook_frame;
                if (intact)
                {
                    [unroll]
                    for (int vertex_id = 0; vertex_id < 4; vertex_id++)
                    {
                        float2 uv = float2(
                            vertex_id >= 2 ? 1.0 : 0.0,
                            vertex_id & 1);
                        v2f o = base_output;
                        o.vertex = project_image_position(
                            float3(uv - 0.5, 0.0),
                            L,
                            rs,
                            pivot,
                            translation,
                            root_mat,
                            root_pos,
                            cam_pos,
                            cam_rot_inv,
                            tan_half_fov,
                            aspect);
                        o.cell_uv = uv;
                        o.image_uv = flipbook_uv(
                            uv,
                            L.flipbook_cols,
                            L.flipbook_rows,
                            tile);
                        o.image_uv = o.image_uv * L.texture_st.xy
                            + L.texture_st.zw * _Time.y;
                        UNITY_TRANSFER_VERTEX_OUTPUT_STEREO(input[0], o);
                        stream.Append(o);
                    }
                    stream.RestartStrip();
                    return;
                }

                int shard_count = clamp(
                    (int)round(L.shatter.shard_count),
                    2,
                    IMAGE_SHATTER_MAX_SHARDS);
                int effect_seed = (int)floor(L.shatter.seed);
                base_output.fade_id |= ((uint)effect_seed & IMAGE_SHATTER_SEED_MASK)
                    << IMAGE_SHATTER_SEED_SHIFT;
                float2 triangle_uv = (
                    input[0].cell_uv
                    + input[1].cell_uv
                    + input[2].cell_uv) / 3.0;
                float2 nearest_seed;
                float nearest_distance_squared;
                int nearest_id = image_shatter_nearest(
                    triangle_uv,
                    shard_count,
                    effect_seed,
                    nearest_seed,
                    nearest_distance_squared);

                float triangle_radius_squared = 0.0;
                [unroll]
                for (int vertex_id = 0; vertex_id < 3; vertex_id++)
                {
                    float2 from_center = input[vertex_id].cell_uv - triangle_uv;
                    triangle_radius_squared = max(
                        triangle_radius_squared,
                        dot(from_center, from_center));
                }

                float candidate_radius = sqrt(nearest_distance_squared)
                    + sqrt(triangle_radius_squared) * 2.0
                    + 0.00001;
                float candidate_radius_squared = candidate_radius * candidate_radius;
                int candidate_ids[IMAGE_SHATTER_MAX_CANDIDATES];
                float candidate_distances[IMAGE_SHATTER_MAX_CANDIDATES];
                int candidate_count = 0;
                int nearest_candidate_index = 0;

                [unroll]
                for (int slot = 0;
                    slot < IMAGE_SHATTER_MAX_CANDIDATES;
                    slot++)
                {
                    candidate_ids[slot] = 0;
                    candidate_distances[slot] = 1e20;
                }

                [loop]
                for (int shard_id = 0;
                    shard_id < IMAGE_SHATTER_MAX_SHARDS;
                    shard_id++)
                {
                    if (shard_id >= shard_count)
                        break;

                    float2 seed_uv = shard_id == nearest_id
                        ? nearest_seed
                        : image_shatter_seed(shard_id, effect_seed);
                    float distance_squared = shard_id == nearest_id
                        ? nearest_distance_squared
                        : dot(seed_uv - triangle_uv, seed_uv - triangle_uv);
                    if (distance_squared > candidate_radius_squared)
                        continue;

                    if (candidate_count < IMAGE_SHATTER_MAX_CANDIDATES)
                    {
                        if (shard_id == nearest_id)
                            nearest_candidate_index = candidate_count;
                        candidate_ids[candidate_count] = shard_id;
                        candidate_distances[candidate_count] = distance_squared;
                        candidate_count++;
                        continue;
                    }

                    int farthest = 0;
                    float farthest_distance = candidate_distances[0];
                    [unroll]
                    for (int probe = 1;
                        probe < IMAGE_SHATTER_MAX_CANDIDATES;
                        probe++)
                    {
                        if (candidate_distances[probe] > farthest_distance)
                        {
                            farthest = probe;
                            farthest_distance = candidate_distances[probe];
                        }
                    }

                    if (distance_squared < farthest_distance)
                    {
                        if (shard_id == nearest_id)
                            nearest_candidate_index = farthest;
                        candidate_ids[farthest] = shard_id;
                        candidate_distances[farthest] = distance_squared;
                    }
                }

                int first_candidate_id = candidate_ids[0];
                candidate_ids[0] = candidate_ids[nearest_candidate_index];
                candidate_ids[nearest_candidate_index] = first_candidate_id;

                uint4 packed_candidate_ids = uint4(
                    image_shatter_pack_candidate_ids(
                        candidate_ids[0],
                        candidate_ids[1],
                        candidate_ids[2],
                        candidate_ids[3]),
                    image_shatter_pack_candidate_ids(
                        candidate_ids[4],
                        candidate_ids[5],
                        candidate_ids[6],
                        candidate_ids[7]),
                    image_shatter_pack_candidate_ids(
                        candidate_ids[8],
                        candidate_ids[9],
                        candidate_ids[10],
                        candidate_ids[11]),
                    image_shatter_pack_candidate_ids(
                        candidate_ids[12],
                        candidate_ids[13],
                        candidate_ids[14],
                        candidate_ids[15]));

                [loop]
                for (int candidate = 0;
                    candidate < IMAGE_SHATTER_MAX_CANDIDATES;
                    candidate++)
                {
                    if (candidate >= candidate_count)
                        break;

                    int shard_id = candidate_ids[candidate];
                    float2 seed_uv = shard_id == nearest_id
                        ? nearest_seed
                        : image_shatter_seed(shard_id, effect_seed);
                    ImageShatterMotion motion = image_shatter_evaluate(
                        shard_id,
                        seed_uv,
                        effect_seed,
                        L.shatter);
                    uint packed_alpha = (uint)round(saturate(motion.alpha) * 65535.0);
                    uint shard_meta = (
                        (uint)shard_id & IMAGE_SHATTER_SHARD_ID_MASK)
                        | ((uint)candidate_count
                            << IMAGE_SHATTER_CANDIDATE_COUNT_SHIFT)
                        | (packed_alpha << IMAGE_SHATTER_ALPHA_SHIFT);

                    [unroll]
                    for (int vertex_id = 0; vertex_id < 3; vertex_id++)
                    {
                        float3 local = input[vertex_id].vertex.xyz
                            - motion.pivot;
                        local = image_shatter_rotate_axis_angle(
                            local,
                            motion.axis,
                            motion.sine,
                            motion.cosine);
                        local += motion.pivot + motion.displacement;

                        float2 uv = input[vertex_id].cell_uv;
                        v2f o = base_output;
                        o.vertex = project_image_position(
                            local,
                            L,
                            rs,
                            pivot,
                            translation,
                            root_mat,
                            root_pos,
                            cam_pos,
                            cam_rot_inv,
                            tan_half_fov,
                            aspect);
                        o.cell_uv = uv;
                        o.image_uv = flipbook_uv(
                            uv,
                            L.flipbook_cols,
                            L.flipbook_rows,
                            tile);
                        o.image_uv = o.image_uv * L.texture_st.xy
                            + L.texture_st.zw * _Time.y;
                        o.candidate_ids = packed_candidate_ids;
                        o.shard_meta = shard_meta;
                        UNITY_TRANSFER_VERTEX_OUTPUT_STEREO(input[0], o);
                        stream.Append(o);
                    }
                    stream.RestartStrip();
                }
            }
            float4 frag(v2f i) : SV_Target
            {
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);

                float fade     = f16tof32(i.fade_id & 0xFFFFu);
                uint  image_id = (i.fade_id >> 16) & 0x1Fu;
                float shatter_alpha = 1.0;
                if ((i.shard_meta & IMAGE_SHATTER_INTACT_META) == 0u)
                {
                    int effect_seed = (int)(
                        (i.fade_id >> IMAGE_SHATTER_SEED_SHIFT)
                        & IMAGE_SHATTER_SEED_MASK);
                    int shard_id = (int)(
                        i.shard_meta & IMAGE_SHATTER_SHARD_ID_MASK);
                    int candidate_count = (int)((
                        i.shard_meta >> IMAGE_SHATTER_CANDIDATE_COUNT_SHIFT)
                        & 0x1fu);
                    float2 assigned_seed = image_shatter_seed(
                        shard_id,
                        effect_seed);
                    float2 assigned_delta = i.cell_uv - assigned_seed;
                    float assigned_distance = dot(
                        assigned_delta,
                        assigned_delta);

                    [loop]
                    for (int candidate = 0;
                        candidate < IMAGE_SHATTER_MAX_CANDIDATES;
                        candidate++)
                    {
                        if (candidate >= candidate_count)
                            break;

                        int candidate_id = image_shatter_unpack_candidate_id(
                            i.candidate_ids,
                            candidate);
                        if (candidate_id == shard_id)
                            continue;

                        float2 candidate_seed = image_shatter_seed(
                            candidate_id,
                            effect_seed);
                        float2 candidate_delta = i.cell_uv - candidate_seed;
                        float candidate_distance = dot(
                            candidate_delta,
                            candidate_delta);
                        if (candidate_distance < assigned_distance
                            || (candidate_distance == assigned_distance
                                && candidate_id < shard_id))
                            clip(-1.0);
                    }

                    shatter_alpha = ((
                        i.shard_meta >> IMAGE_SHATTER_ALPHA_SHIFT)
                        & IMAGE_SHATTER_ALPHA_MASK)
                        * (1.0 / 65535.0);
                }


                float4 color = unpack_f16x4(i.color_packed);

                float4 image_color = float4(1, 1, 1, 1);
                [forcecase] switch(image_id)
                {
                    // <<< AUTOGEN_IMAGE_TEXTURE_BEGIN >>>
                    //ifex isNotAnimated(_ImageUse0) && _ImageUse0 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(0, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse1) && _ImageUse1 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(1, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse2) && _ImageUse2 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(2, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse3) && _ImageUse3 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(3, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse4) && _ImageUse4 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(4, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse5) && _ImageUse5 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(5, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse6) && _ImageUse6 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(6, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse7) && _ImageUse7 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(7, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse8) && _ImageUse8 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(8, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse9) && _ImageUse9 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(9, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse10) && _ImageUse10 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(10, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse11) && _ImageUse11 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(11, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse12) && _ImageUse12 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(12, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse13) && _ImageUse13 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(13, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse14) && _ImageUse14 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(14, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse15) && _ImageUse15 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(15, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse16) && _ImageUse16 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(16, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse17) && _ImageUse17 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(17, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse18) && _ImageUse18 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(18, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse19) && _ImageUse19 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(19, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse20) && _ImageUse20 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(20, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse21) && _ImageUse21 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(21, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse22) && _ImageUse22 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(22, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse23) && _ImageUse23 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(23, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse24) && _ImageUse24 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(24, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse25) && _ImageUse25 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(25, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse26) && _ImageUse26 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(26, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse27) && _ImageUse27 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(27, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse28) && _ImageUse28 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(28, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse29) && _ImageUse29 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(29, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse30) && _ImageUse30 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(30, i.image_uv)
                    //endex
                    //ifex isNotAnimated(_ImageUse31) && _ImageUse31 == 0
                    DISPATCH_IMAGE_TEXTURE_CASE(31, i.image_uv)
                    //endex
                    // <<< AUTOGEN_IMAGE_TEXTURE_END >>>
                    default: image_color = float4(1, 1, 1, 1); break;
                }

                float2 rg = unpack_f16x2(i.chroma_packed.x);
                float2 bt = unpack_f16x2(i.chroma_packed.y);
                float3 key_color  = float3(rg.x, rg.y, bt.x);
                float  cutoff     = bt.y;
                float  feathering = f16tof32(i.chroma_extra & 0xFFFFu);
                if (cutoff >= 0.001)
                {
                    float3 diff = image_color.rgb - key_color;
                    float  d    = sqrt(dot(diff, diff));
                    image_color.a *= saturate((d - cutoff) / max(feathering, 0.001));
                }

                float4 final_color = image_color * color;
                final_color.a *= fade * shatter_alpha;
                clip(final_color.a - _AlphaCutoff);

                return float4(final_color.rgb * final_color.a, final_color.a);
            }
            ENDCG
        }
    }
}

// UNITY_SHADER_NO_UPGRADE
Shader "GekikaraStore/dev/Imagery"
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

        [HideInInspector][Toggle] _ImageUse0 ("", Float) = 0
        [HideInInspector] m_start_image_pass0 (" --{reference_property:_ImageUse0}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace0 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex0 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture0 ("Image", 2D) = "white" {}
            [HDR] _ImageColor0 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition0 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation0 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale0 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot0 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook0 ("Flipbook", Float) = 0
                _ImageFlipbookCols0 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows0 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed0 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook0 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey0 ("Chroma Key", Float) = 0
                _ImageChromaKey0 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold0 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering0 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey0 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass0 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel0 ("Image 0", Int) = 0

        [HideInInspector][Toggle] _ImageUse1 ("", Float) = 0
        [HideInInspector] m_start_image_pass1 (" --{reference_property:_ImageUse1}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace1 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex1 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture1 ("Image", 2D) = "white" {}
            [HDR] _ImageColor1 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition1 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation1 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale1 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot1 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook1 ("Flipbook", Float) = 0
                _ImageFlipbookCols1 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows1 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed1 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook1 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey1 ("Chroma Key", Float) = 0
                _ImageChromaKey1 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold1 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering1 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey1 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass1 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel1 ("Image 1", Int) = 0

        [HideInInspector][Toggle] _ImageUse2 ("", Float) = 0
        [HideInInspector] m_start_image_pass2 (" --{reference_property:_ImageUse2}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace2 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex2 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture2 ("Image", 2D) = "white" {}
            [HDR] _ImageColor2 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition2 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation2 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale2 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot2 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook2 ("Flipbook", Float) = 0
                _ImageFlipbookCols2 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows2 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed2 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook2 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey2 ("Chroma Key", Float) = 0
                _ImageChromaKey2 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold2 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering2 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey2 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass2 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel2 ("Image 2", Int) = 0

        [HideInInspector][Toggle] _ImageUse3 ("", Float) = 0
        [HideInInspector] m_start_image_pass3 (" --{reference_property:_ImageUse3}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace3 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex3 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture3 ("Image", 2D) = "white" {}
            [HDR] _ImageColor3 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition3 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation3 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale3 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot3 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook3 ("Flipbook", Float) = 0
                _ImageFlipbookCols3 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows3 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed3 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook3 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey3 ("Chroma Key", Float) = 0
                _ImageChromaKey3 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold3 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering3 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey3 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass3 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel3 ("Image 3", Int) = 0

        [HideInInspector][Toggle] _ImageUse4 ("", Float) = 0
        [HideInInspector] m_start_image_pass4 (" --{reference_property:_ImageUse4}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace4 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex4 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture4 ("Image", 2D) = "white" {}
            [HDR] _ImageColor4 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition4 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation4 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale4 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot4 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook4 ("Flipbook", Float) = 0
                _ImageFlipbookCols4 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows4 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed4 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook4 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey4 ("Chroma Key", Float) = 0
                _ImageChromaKey4 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold4 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering4 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey4 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass4 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel4 ("Image 4", Int) = 0

        [HideInInspector][Toggle] _ImageUse5 ("", Float) = 0
        [HideInInspector] m_start_image_pass5 (" --{reference_property:_ImageUse5}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace5 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex5 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture5 ("Image", 2D) = "white" {}
            [HDR] _ImageColor5 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition5 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation5 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale5 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot5 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook5 ("Flipbook", Float) = 0
                _ImageFlipbookCols5 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows5 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed5 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook5 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey5 ("Chroma Key", Float) = 0
                _ImageChromaKey5 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold5 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering5 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey5 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass5 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel5 ("Image 5", Int) = 0

        [HideInInspector][Toggle] _ImageUse6 ("", Float) = 0
        [HideInInspector] m_start_image_pass6 (" --{reference_property:_ImageUse6}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace6 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex6 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture6 ("Image", 2D) = "white" {}
            [HDR] _ImageColor6 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition6 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation6 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale6 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot6 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook6 ("Flipbook", Float) = 0
                _ImageFlipbookCols6 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows6 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed6 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook6 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey6 ("Chroma Key", Float) = 0
                _ImageChromaKey6 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold6 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering6 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey6 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass6 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel6 ("Image 6", Int) = 0

        [HideInInspector][Toggle] _ImageUse7 ("", Float) = 0
        [HideInInspector] m_start_image_pass7 (" --{reference_property:_ImageUse7}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace7 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex7 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture7 ("Image", 2D) = "white" {}
            [HDR] _ImageColor7 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition7 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation7 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale7 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot7 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook7 ("Flipbook", Float) = 0
                _ImageFlipbookCols7 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows7 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed7 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook7 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey7 ("Chroma Key", Float) = 0
                _ImageChromaKey7 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold7 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering7 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey7 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass7 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel7 ("Image 7", Int) = 0

        [HideInInspector][Toggle] _ImageUse8 ("", Float) = 0
        [HideInInspector] m_start_image_pass8 (" --{reference_property:_ImageUse8}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace8 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex8 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture8 ("Image", 2D) = "white" {}
            [HDR] _ImageColor8 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition8 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation8 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale8 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot8 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook8 ("Flipbook", Float) = 0
                _ImageFlipbookCols8 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows8 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed8 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook8 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey8 ("Chroma Key", Float) = 0
                _ImageChromaKey8 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold8 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering8 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey8 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass8 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel8 ("Image 8", Int) = 0

        [HideInInspector][Toggle] _ImageUse9 ("", Float) = 0
        [HideInInspector] m_start_image_pass9 (" --{reference_property:_ImageUse9}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace9 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex9 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture9 ("Image", 2D) = "white" {}
            [HDR] _ImageColor9 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition9 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation9 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale9 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot9 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook9 ("Flipbook", Float) = 0
                _ImageFlipbookCols9 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows9 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed9 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook9 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey9 ("Chroma Key", Float) = 0
                _ImageChromaKey9 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold9 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering9 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey9 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass9 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel9 ("Image 9", Int) = 0

        [HideInInspector][Toggle] _ImageUse10 ("", Float) = 0
        [HideInInspector] m_start_image_pass10 (" --{reference_property:_ImageUse10}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace10 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex10 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture10 ("Image", 2D) = "white" {}
            [HDR] _ImageColor10 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition10 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation10 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale10 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot10 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook10 ("Flipbook", Float) = 0
                _ImageFlipbookCols10 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows10 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed10 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook10 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey10 ("Chroma Key", Float) = 0
                _ImageChromaKey10 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold10 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering10 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey10 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass10 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel10 ("Image 10", Int) = 0

        [HideInInspector][Toggle] _ImageUse11 ("", Float) = 0
        [HideInInspector] m_start_image_pass11 (" --{reference_property:_ImageUse11}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace11 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex11 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture11 ("Image", 2D) = "white" {}
            [HDR] _ImageColor11 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition11 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation11 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale11 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot11 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook11 ("Flipbook", Float) = 0
                _ImageFlipbookCols11 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows11 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed11 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook11 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey11 ("Chroma Key", Float) = 0
                _ImageChromaKey11 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold11 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering11 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey11 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass11 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel11 ("Image 11", Int) = 0

        [HideInInspector][Toggle] _ImageUse12 ("", Float) = 0
        [HideInInspector] m_start_image_pass12 (" --{reference_property:_ImageUse12}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace12 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex12 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture12 ("Image", 2D) = "white" {}
            [HDR] _ImageColor12 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition12 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation12 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale12 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot12 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook12 ("Flipbook", Float) = 0
                _ImageFlipbookCols12 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows12 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed12 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook12 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey12 ("Chroma Key", Float) = 0
                _ImageChromaKey12 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold12 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering12 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey12 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass12 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel12 ("Image 12", Int) = 0

        [HideInInspector][Toggle] _ImageUse13 ("", Float) = 0
        [HideInInspector] m_start_image_pass13 (" --{reference_property:_ImageUse13}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace13 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex13 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture13 ("Image", 2D) = "white" {}
            [HDR] _ImageColor13 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition13 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation13 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale13 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot13 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook13 ("Flipbook", Float) = 0
                _ImageFlipbookCols13 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows13 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed13 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook13 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey13 ("Chroma Key", Float) = 0
                _ImageChromaKey13 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold13 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering13 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey13 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass13 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel13 ("Image 13", Int) = 0

        [HideInInspector][Toggle] _ImageUse14 ("", Float) = 0
        [HideInInspector] m_start_image_pass14 (" --{reference_property:_ImageUse14}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace14 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex14 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture14 ("Image", 2D) = "white" {}
            [HDR] _ImageColor14 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition14 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation14 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale14 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot14 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook14 ("Flipbook", Float) = 0
                _ImageFlipbookCols14 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows14 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed14 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook14 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey14 ("Chroma Key", Float) = 0
                _ImageChromaKey14 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold14 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering14 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey14 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass14 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel14 ("Image 14", Int) = 0

        [HideInInspector][Toggle] _ImageUse15 ("", Float) = 0
        [HideInInspector] m_start_image_pass15 (" --{reference_property:_ImageUse15}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace15 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex15 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture15 ("Image", 2D) = "white" {}
            [HDR] _ImageColor15 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition15 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation15 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale15 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot15 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook15 ("Flipbook", Float) = 0
                _ImageFlipbookCols15 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows15 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed15 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook15 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey15 ("Chroma Key", Float) = 0
                _ImageChromaKey15 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold15 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering15 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey15 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass15 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel15 ("Image 15", Int) = 0

        [HideInInspector][Toggle] _ImageUse16 ("", Float) = 0
        [HideInInspector] m_start_image_pass16 (" --{reference_property:_ImageUse16}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace16 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex16 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture16 ("Image", 2D) = "white" {}
            [HDR] _ImageColor16 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition16 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation16 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale16 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot16 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook16 ("Flipbook", Float) = 0
                _ImageFlipbookCols16 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows16 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed16 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook16 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey16 ("Chroma Key", Float) = 0
                _ImageChromaKey16 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold16 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering16 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey16 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass16 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel16 ("Image 16", Int) = 0

        [HideInInspector][Toggle] _ImageUse17 ("", Float) = 0
        [HideInInspector] m_start_image_pass17 (" --{reference_property:_ImageUse17}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace17 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex17 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture17 ("Image", 2D) = "white" {}
            [HDR] _ImageColor17 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition17 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation17 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale17 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot17 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook17 ("Flipbook", Float) = 0
                _ImageFlipbookCols17 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows17 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed17 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook17 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey17 ("Chroma Key", Float) = 0
                _ImageChromaKey17 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold17 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering17 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey17 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass17 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel17 ("Image 17", Int) = 0

        [HideInInspector][Toggle] _ImageUse18 ("", Float) = 0
        [HideInInspector] m_start_image_pass18 (" --{reference_property:_ImageUse18}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace18 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex18 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture18 ("Image", 2D) = "white" {}
            [HDR] _ImageColor18 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition18 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation18 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale18 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot18 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook18 ("Flipbook", Float) = 0
                _ImageFlipbookCols18 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows18 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed18 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook18 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey18 ("Chroma Key", Float) = 0
                _ImageChromaKey18 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold18 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering18 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey18 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass18 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel18 ("Image 18", Int) = 0

        [HideInInspector][Toggle] _ImageUse19 ("", Float) = 0
        [HideInInspector] m_start_image_pass19 (" --{reference_property:_ImageUse19}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace19 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex19 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture19 ("Image", 2D) = "white" {}
            [HDR] _ImageColor19 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition19 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation19 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale19 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot19 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook19 ("Flipbook", Float) = 0
                _ImageFlipbookCols19 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows19 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed19 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook19 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey19 ("Chroma Key", Float) = 0
                _ImageChromaKey19 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold19 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering19 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey19 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass19 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel19 ("Image 19", Int) = 0

        [HideInInspector][Toggle] _ImageUse20 ("", Float) = 0
        [HideInInspector] m_start_image_pass20 (" --{reference_property:_ImageUse20}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace20 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex20 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture20 ("Image", 2D) = "white" {}
            [HDR] _ImageColor20 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition20 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation20 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale20 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot20 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook20 ("Flipbook", Float) = 0
                _ImageFlipbookCols20 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows20 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed20 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook20 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey20 ("Chroma Key", Float) = 0
                _ImageChromaKey20 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold20 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering20 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey20 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass20 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel20 ("Image 20", Int) = 0

        [HideInInspector][Toggle] _ImageUse21 ("", Float) = 0
        [HideInInspector] m_start_image_pass21 (" --{reference_property:_ImageUse21}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace21 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex21 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture21 ("Image", 2D) = "white" {}
            [HDR] _ImageColor21 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition21 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation21 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale21 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot21 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook21 ("Flipbook", Float) = 0
                _ImageFlipbookCols21 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows21 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed21 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook21 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey21 ("Chroma Key", Float) = 0
                _ImageChromaKey21 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold21 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering21 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey21 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass21 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel21 ("Image 21", Int) = 0

        [HideInInspector][Toggle] _ImageUse22 ("", Float) = 0
        [HideInInspector] m_start_image_pass22 (" --{reference_property:_ImageUse22}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace22 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex22 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture22 ("Image", 2D) = "white" {}
            [HDR] _ImageColor22 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition22 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation22 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale22 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot22 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook22 ("Flipbook", Float) = 0
                _ImageFlipbookCols22 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows22 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed22 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook22 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey22 ("Chroma Key", Float) = 0
                _ImageChromaKey22 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold22 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering22 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey22 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass22 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel22 ("Image 22", Int) = 0

        [HideInInspector][Toggle] _ImageUse23 ("", Float) = 0
        [HideInInspector] m_start_image_pass23 (" --{reference_property:_ImageUse23}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace23 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex23 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture23 ("Image", 2D) = "white" {}
            [HDR] _ImageColor23 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition23 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation23 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale23 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot23 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook23 ("Flipbook", Float) = 0
                _ImageFlipbookCols23 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows23 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed23 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook23 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey23 ("Chroma Key", Float) = 0
                _ImageChromaKey23 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold23 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering23 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey23 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass23 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel23 ("Image 23", Int) = 0

        [HideInInspector][Toggle] _ImageUse24 ("", Float) = 0
        [HideInInspector] m_start_image_pass24 (" --{reference_property:_ImageUse24}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace24 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex24 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture24 ("Image", 2D) = "white" {}
            [HDR] _ImageColor24 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition24 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation24 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale24 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot24 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook24 ("Flipbook", Float) = 0
                _ImageFlipbookCols24 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows24 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed24 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook24 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey24 ("Chroma Key", Float) = 0
                _ImageChromaKey24 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold24 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering24 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey24 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass24 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel24 ("Image 24", Int) = 0

        [HideInInspector][Toggle] _ImageUse25 ("", Float) = 0
        [HideInInspector] m_start_image_pass25 (" --{reference_property:_ImageUse25}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace25 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex25 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture25 ("Image", 2D) = "white" {}
            [HDR] _ImageColor25 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition25 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation25 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale25 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot25 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook25 ("Flipbook", Float) = 0
                _ImageFlipbookCols25 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows25 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed25 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook25 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey25 ("Chroma Key", Float) = 0
                _ImageChromaKey25 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold25 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering25 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey25 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass25 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel25 ("Image 25", Int) = 0

        [HideInInspector][Toggle] _ImageUse26 ("", Float) = 0
        [HideInInspector] m_start_image_pass26 (" --{reference_property:_ImageUse26}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace26 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex26 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture26 ("Image", 2D) = "white" {}
            [HDR] _ImageColor26 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition26 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation26 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale26 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot26 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook26 ("Flipbook", Float) = 0
                _ImageFlipbookCols26 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows26 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed26 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook26 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey26 ("Chroma Key", Float) = 0
                _ImageChromaKey26 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold26 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering26 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey26 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass26 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel26 ("Image 26", Int) = 0

        [HideInInspector][Toggle] _ImageUse27 ("", Float) = 0
        [HideInInspector] m_start_image_pass27 (" --{reference_property:_ImageUse27}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace27 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex27 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture27 ("Image", 2D) = "white" {}
            [HDR] _ImageColor27 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition27 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation27 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale27 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot27 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook27 ("Flipbook", Float) = 0
                _ImageFlipbookCols27 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows27 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed27 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook27 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey27 ("Chroma Key", Float) = 0
                _ImageChromaKey27 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold27 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering27 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey27 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass27 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel27 ("Image 27", Int) = 0

        [HideInInspector][Toggle] _ImageUse28 ("", Float) = 0
        [HideInInspector] m_start_image_pass28 (" --{reference_property:_ImageUse28}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace28 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex28 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture28 ("Image", 2D) = "white" {}
            [HDR] _ImageColor28 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition28 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation28 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale28 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot28 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook28 ("Flipbook", Float) = 0
                _ImageFlipbookCols28 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows28 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed28 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook28 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey28 ("Chroma Key", Float) = 0
                _ImageChromaKey28 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold28 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering28 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey28 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass28 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel28 ("Image 28", Int) = 0

        [HideInInspector][Toggle] _ImageUse29 ("", Float) = 0
        [HideInInspector] m_start_image_pass29 (" --{reference_property:_ImageUse29}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace29 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex29 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture29 ("Image", 2D) = "white" {}
            [HDR] _ImageColor29 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition29 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation29 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale29 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot29 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook29 ("Flipbook", Float) = 0
                _ImageFlipbookCols29 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows29 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed29 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook29 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey29 ("Chroma Key", Float) = 0
                _ImageChromaKey29 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold29 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering29 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey29 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass29 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel29 ("Image 29", Int) = 0

        [HideInInspector][Toggle] _ImageUse30 ("", Float) = 0
        [HideInInspector] m_start_image_pass30 (" --{reference_property:_ImageUse30}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace30 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex30 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture30 ("Image", 2D) = "white" {}
            [HDR] _ImageColor30 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition30 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation30 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale30 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot30 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook30 ("Flipbook", Float) = 0
                _ImageFlipbookCols30 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows30 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed30 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook30 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey30 ("Chroma Key", Float) = 0
                _ImageChromaKey30 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold30 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering30 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey30 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass30 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel30 ("Image 30", Int) = 0

        [HideInInspector][Toggle] _ImageUse31 ("", Float) = 0
        [HideInInspector] m_start_image_pass31 (" --{reference_property:_ImageUse31}", Float) = 0
            [Enum(Screen, 0, World, 1)] _ImageWorldSpace31 ("Space", Int) = 0
            [Enum(None, 0, Root 1, 1, Root 2, 2, Root 3, 3, Root 4, 4, Root 5, 5)] _ImageRootIndex31 ("Root", Int) = 0
            [StylizedLargeTexture] _ImageTexture31 ("Image", 2D) = "white" {}
            [HDR] _ImageColor31 ("Color", Color) = (1, 1, 1, 1)
            [Vector3] _ImagePosition31 ("Position", Vector) = (0, 0, 50, 0)
            [Vector3] _ImageRotation31 ("Rotation", Vector) = (0, 0, 0, 0)
            [Vector3] _ImageScale31 ("Scale", Vector) = (1, 1, 1, 0)
            [Vector2] _ImagePivot31 ("Pivot", Vector) = (0, 0, 0, 0)
            [HideInInspector] m_start_flipbook31 ("Flipbook", Float) = 0
                _ImageFlipbookCols31 ("Columns", Range(1, 16)) = 1
                _ImageFlipbookRows31 ("Rows", Range(1, 16)) = 1
                _ImageFlipbookSpeed31 ("Speed (FPS)", Range(0, 60)) = 0
            [HideInInspector] m_end_flipbook31 ("Flipbook", Float) = 0
            [HideInInspector] m_start_chromakey31 ("Chroma Key", Float) = 0
                _ImageChromaKey31 ("Key Color", Color) = (0, 1, 0, 1)
                _ImageChromaThreshold31 ("Threshold", Range(0, 1)) = 0
                _ImageChromaFeathering31 ("Feathering", Range(0, 1)) = 0
            [HideInInspector] m_end_chromakey31 ("Chroma Key", Float) = 0
        [HideInInspector] m_end_image_pass31 ("", Float) = 0
        [DynamicThryLabel] _ImageLabel31 ("Image 31", Int) = 0


        [HideInInspector] m_start_rendering_settings ("Rendering Settings", Float) = 0
            [HideInInspector] m_start_render_settings ("Render", Float) = 0
                [Enum(UnityEngine.Rendering.CullMode)] _Cull ("Cull", Float) = 2
                [Enum(UnityEngine.Rendering.CompareFunction)] _ZTest ("ZTest", Float) = 4
                [Enum(UnityEngine.Rendering.BlendMode)] _SourceBlend ("Source Blend", Float) = 1
                [Enum(UnityEngine.Rendering.BlendMode)] _DestinationBlend ("Destination Blend", Float) = 10
                [Enum(Off, 0, On, 1)] _ZWrite ("ZWrite", Int) = 1
                _AlphaCutoff ("Alpha Cutoff", Range(0, 1)) = 0.0001
                _FadeDistance ("Fade Distance", Float) = 200
            [HideInInspector] m_end_render_settings ("Render", Float) = 0

            [HideInInspector] m_start_stencil_settings ("Stencil", Float) = 0
                [IntRange] _ImageStencilRef ("Reference", Range(0, 255)) = 0
                [IntRange] _ImageStencilReadMask ("Read Mask", Range(0, 255)) = 255
                [IntRange] _ImageStencilWriteMask ("Write Mask", Range(0, 255)) = 255
                [Enum(UnityEngine.Rendering.CompareFunction)] _ImageStencilComp ("Compare", Float) = 8
                [Enum(UnityEngine.Rendering.StencilOp)] _ImageStencilPass ("Pass", Float) = 0
                [Enum(UnityEngine.Rendering.StencilOp)] _ImageStencilFail ("Fail", Float) = 0
                [Enum(UnityEngine.Rendering.StencilOp)] _ImageStencilZFail ("ZFail", Float) = 0
            [HideInInspector] m_end_stencil_settings ("Stencil", Float) = 0

            [HideInInspector] m_start_utility_settings ("Utility", Float) = 0
            [HideInInspector] m_end_utility_settings ("Utility", Float) = 0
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
            float _VRFOV;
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

            struct ImageLayer
            {
                float use;
                float4 color;
                float4 position, rotation, scale, pivot;
                int world_space, root_index;
                float flipbook_cols, flipbook_rows, flipbook_speed;
                float4 texture_st;
                float4 chroma_key;
                float chroma_threshold, chroma_feathering;
            };

            DEFINE_IMAGE_LAYER_UNIFORMS(0);
            DEFINE_IMAGE_LAYER_UNIFORMS(1);
            DEFINE_IMAGE_LAYER_UNIFORMS(2);
            DEFINE_IMAGE_LAYER_UNIFORMS(3);
            DEFINE_IMAGE_LAYER_UNIFORMS(4);
            DEFINE_IMAGE_LAYER_UNIFORMS(5);
            DEFINE_IMAGE_LAYER_UNIFORMS(6);
            DEFINE_IMAGE_LAYER_UNIFORMS(7);
            DEFINE_IMAGE_LAYER_UNIFORMS(8);
            DEFINE_IMAGE_LAYER_UNIFORMS(9);
            DEFINE_IMAGE_LAYER_UNIFORMS(10);
            DEFINE_IMAGE_LAYER_UNIFORMS(11);
            DEFINE_IMAGE_LAYER_UNIFORMS(12);
            DEFINE_IMAGE_LAYER_UNIFORMS(13);
            DEFINE_IMAGE_LAYER_UNIFORMS(14);
            DEFINE_IMAGE_LAYER_UNIFORMS(15);
            DEFINE_IMAGE_LAYER_UNIFORMS(16);
            DEFINE_IMAGE_LAYER_UNIFORMS(17);
            DEFINE_IMAGE_LAYER_UNIFORMS(18);
            DEFINE_IMAGE_LAYER_UNIFORMS(19);
            DEFINE_IMAGE_LAYER_UNIFORMS(20);
            DEFINE_IMAGE_LAYER_UNIFORMS(21);
            DEFINE_IMAGE_LAYER_UNIFORMS(22);
            DEFINE_IMAGE_LAYER_UNIFORMS(23);
            DEFINE_IMAGE_LAYER_UNIFORMS(24);
            DEFINE_IMAGE_LAYER_UNIFORMS(25);
            DEFINE_IMAGE_LAYER_UNIFORMS(26);
            DEFINE_IMAGE_LAYER_UNIFORMS(27);
            DEFINE_IMAGE_LAYER_UNIFORMS(28);
            DEFINE_IMAGE_LAYER_UNIFORMS(29);
            DEFINE_IMAGE_LAYER_UNIFORMS(30);
            DEFINE_IMAGE_LAYER_UNIFORMS(31);

            // 32 textures share a single sampler (sampler_ImageTexture0).
            Texture2D _ImageTexture0, _ImageTexture1, _ImageTexture2, _ImageTexture3;
            Texture2D _ImageTexture4, _ImageTexture5, _ImageTexture6, _ImageTexture7;
            Texture2D _ImageTexture8, _ImageTexture9, _ImageTexture10, _ImageTexture11;
            Texture2D _ImageTexture12, _ImageTexture13, _ImageTexture14, _ImageTexture15;
            Texture2D _ImageTexture16, _ImageTexture17, _ImageTexture18, _ImageTexture19;
            Texture2D _ImageTexture20, _ImageTexture21, _ImageTexture22, _ImageTexture23;
            Texture2D _ImageTexture24, _ImageTexture25, _ImageTexture26, _ImageTexture27;
            Texture2D _ImageTexture28, _ImageTexture29, _ImageTexture30, _ImageTexture31;
            SamplerState sampler_ImageTexture0;

            struct appdata_image
            {
                float4 vertex : POSITION;
                float2 uv  : TEXCOORD0;
                float2 uv2 : TEXCOORD1;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            struct v2f
            {
                float4 vertex : SV_POSITION;
                float2 image_uv : TEXCOORD0;
                nointerpolation uint2 color_packed  : TEXCOORD1;
                nointerpolation uint  fade_id       : TEXCOORD2;
                nointerpolation uint2 chroma_packed : TEXCOORD3;
                nointerpolation uint  chroma_extra  : TEXCOORD4;
                UNITY_VERTEX_OUTPUT_STEREO
            };

            // Positive-modulo wrap so negative `tile` (Animator-driven negative
            // flipbook_speed) doesn't sample a negative cell.
            inline float2 flipbook_uv(float2 uv, float cols, float rows, float tile)
            {
                float total = max(cols * rows, 1.0);
                tile = floor(tile - total * floor(tile / total));   // positive fmod
                float col = tile - cols * floor(tile / cols);       // positive fmod
                float row = rows - 1.0 - floor(tile / cols);
                return (uv + float2(col, row)) / float2(cols, rows);
            }

                        DEFINE_IMAGE_LAYER_LOADER(0)
            DEFINE_IMAGE_LAYER_LOADER(1)
            DEFINE_IMAGE_LAYER_LOADER(2)
            DEFINE_IMAGE_LAYER_LOADER(3)
            DEFINE_IMAGE_LAYER_LOADER(4)
            DEFINE_IMAGE_LAYER_LOADER(5)
            DEFINE_IMAGE_LAYER_LOADER(6)
            DEFINE_IMAGE_LAYER_LOADER(7)
            DEFINE_IMAGE_LAYER_LOADER(8)
            DEFINE_IMAGE_LAYER_LOADER(9)
            DEFINE_IMAGE_LAYER_LOADER(10)
            DEFINE_IMAGE_LAYER_LOADER(11)
            DEFINE_IMAGE_LAYER_LOADER(12)
            DEFINE_IMAGE_LAYER_LOADER(13)
            DEFINE_IMAGE_LAYER_LOADER(14)
            DEFINE_IMAGE_LAYER_LOADER(15)
            DEFINE_IMAGE_LAYER_LOADER(16)
            DEFINE_IMAGE_LAYER_LOADER(17)
            DEFINE_IMAGE_LAYER_LOADER(18)
            DEFINE_IMAGE_LAYER_LOADER(19)
            DEFINE_IMAGE_LAYER_LOADER(20)
            DEFINE_IMAGE_LAYER_LOADER(21)
            DEFINE_IMAGE_LAYER_LOADER(22)
            DEFINE_IMAGE_LAYER_LOADER(23)
            DEFINE_IMAGE_LAYER_LOADER(24)
            DEFINE_IMAGE_LAYER_LOADER(25)
            DEFINE_IMAGE_LAYER_LOADER(26)
            DEFINE_IMAGE_LAYER_LOADER(27)
            DEFINE_IMAGE_LAYER_LOADER(28)
            DEFINE_IMAGE_LAYER_LOADER(29)
            DEFINE_IMAGE_LAYER_LOADER(30)
            DEFINE_IMAGE_LAYER_LOADER(31)

            v2f vert(appdata_image v)
            {
                v2f o;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);

                o.vertex        = float4(0, 0, -1, 1);
                o.image_uv      = float2(0, 0);
                o.color_packed  = uint2(0, 0);
                o.fade_id       = 0;
                o.chroma_packed = uint2(0, 0);
                o.chroma_extra  = 0;

                uint image_id = (uint)(v.uv.x * 32.0);

                ImageLayer L = (ImageLayer)0;
                [forcecase] switch(image_id)
                {
                    DISPATCH_IMAGE_LAYER_CASE(0)
                    DISPATCH_IMAGE_LAYER_CASE(1)
                    DISPATCH_IMAGE_LAYER_CASE(2)
                    DISPATCH_IMAGE_LAYER_CASE(3)
                    DISPATCH_IMAGE_LAYER_CASE(4)
                    DISPATCH_IMAGE_LAYER_CASE(5)
                    DISPATCH_IMAGE_LAYER_CASE(6)
                    DISPATCH_IMAGE_LAYER_CASE(7)
                    DISPATCH_IMAGE_LAYER_CASE(8)
                    DISPATCH_IMAGE_LAYER_CASE(9)
                    DISPATCH_IMAGE_LAYER_CASE(10)
                    DISPATCH_IMAGE_LAYER_CASE(11)
                    DISPATCH_IMAGE_LAYER_CASE(12)
                    DISPATCH_IMAGE_LAYER_CASE(13)
                    DISPATCH_IMAGE_LAYER_CASE(14)
                    DISPATCH_IMAGE_LAYER_CASE(15)
                    DISPATCH_IMAGE_LAYER_CASE(16)
                    DISPATCH_IMAGE_LAYER_CASE(17)
                    DISPATCH_IMAGE_LAYER_CASE(18)
                    DISPATCH_IMAGE_LAYER_CASE(19)
                    DISPATCH_IMAGE_LAYER_CASE(20)
                    DISPATCH_IMAGE_LAYER_CASE(21)
                    DISPATCH_IMAGE_LAYER_CASE(22)
                    DISPATCH_IMAGE_LAYER_CASE(23)
                    DISPATCH_IMAGE_LAYER_CASE(24)
                    DISPATCH_IMAGE_LAYER_CASE(25)
                    DISPATCH_IMAGE_LAYER_CASE(26)
                    DISPATCH_IMAGE_LAYER_CASE(27)
                    DISPATCH_IMAGE_LAYER_CASE(28)
                    DISPATCH_IMAGE_LAYER_CASE(29)
                    DISPATCH_IMAGE_LAYER_CASE(30)
                    DISPATCH_IMAGE_LAYER_CASE(31)
                }

                if (L.use < 0.5) return o;

                float3   cam_pos      = apply_vr_eye_offset(_CameraPosition.xyz * CM_TO_METER_SCALE);
                float3x3 cam_rot_inv  = transpose(rotation_matrix(_CameraRotation.xyz * DEG2_RAD));
                float    fov          = is_vr() ? _VRFOV : _CameraFOV;
                float    tan_half_fov = tan(fov * DEG2_RAD * 0.5);
                float    aspect       = get_screen_aspect();

                // Pivot semantics aligned with Text.
                float3   t     = L.position.xyz * CM_TO_METER_SCALE;
                float3   pivot = L.pivot.xyz * PIVOT_SCALE_IMAGE;
                float3x3 rot   = has_rotation(L.rotation.xyz)
                                 ? rotation_matrix(L.rotation.xyz * DEG2_RAD)
                                 : IDENTITY_MATRIX3;
                float3x3 rs    = build_rotation_scale_matrix(rot, L.scale.xyz);

                float3x3 root_mat; float3 root_pos;
                GET_ROOT_TRANSFORM(L.root_index, root_mat, root_pos)

                // Cull once at the layer's center so all 4 corners share the result.
                // Per-corner culling sent some quad vertices to (0,0,-1,1) and others
                // to real positions, exploding the triangle.
                {
                    float3 center_world = mul(rs, -pivot) + t;
                    center_world = apply_root_transform(center_world, L.root_index, root_mat, root_pos);

                    // Margin must cover the rotated quad's bounding sphere; using a
                    // simple max-extent under-counts diagonally rotated quads, so
                    // include the corner length explicitly.
                    float scale_xy = max(L.scale.x, L.scale.y);
                    float margin = MARGIN_BASE_IMAGE * scale_xy * 2.0
                                 + length(float2(IMAGE_QUAD_HALF, IMAGE_QUAD_HALF)) * scale_xy;
                    bool culled = (L.world_space == 0)
                        ? frustum_cull_screen(center_world, margin, cam_pos, cam_rot_inv, tan_half_fov, aspect)
                        : frustum_cull_world(center_world, margin);
                    if (culled) return o;
                }

                // Text-style quad expansion: corner in unrotated local frame.
                float2 corner_uv = v.uv2;
                float2 corner_xy = (corner_uv - 0.5) * 2.0 * IMAGE_QUAD_HALF;
                float3 local_pos = float3(corner_xy, 0);
                float3 world_pos = mul(rs, local_pos - pivot) + t;
                world_pos = apply_root_transform(world_pos, L.root_index, root_mat, root_pos);

                if (L.world_space == 1)
                    o.vertex = project_world_space(mul(unity_ObjectToWorld, float4(world_pos, 1.0)).xyz);
                else
                    o.vertex = project_custom_camera(world_pos, cam_pos, cam_rot_inv, tan_half_fov, aspect);

                float fade_max = max(_FadeDistance, 1.0 + EPSILON);
                float dist = distance(get_camera_position(), mul(unity_ObjectToWorld, float4(0, 0, 0, 1)).xyz);
                float fade = saturate(1.0 - (dist - 1.0) / (fade_max - 1.0));

                o.color_packed = pack_f16x4(L.color);
                o.fade_id      = f32tof16(fade) | ((image_id & 0x1Fu) << 16);

                float tile = _Time.y * L.flipbook_speed;
                o.image_uv = flipbook_uv(corner_uv, L.flipbook_cols, L.flipbook_rows, tile);
                o.image_uv = o.image_uv * L.texture_st.xy + L.texture_st.zw * _Time.y;

                o.chroma_packed = uint2(
                    pack_f16x2(L.chroma_key.r, L.chroma_key.g),
                    pack_f16x2(L.chroma_key.b, L.chroma_threshold));
                o.chroma_extra = f32tof16(L.chroma_feathering);

                return o;
            }

            half4 frag(v2f i) : SV_Target
            {
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);

                float fade     = f16tof32(i.fade_id & 0xFFFFu);
                uint  image_id = (i.fade_id >> 16) & 0x1Fu;

                float4 color = unpack_f16x4(i.color_packed);

                float4 image_color;
                [forcecase] switch(image_id)
                {
                    SAMPLE_IMAGE_TEXTURE_CASE(0, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(1, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(2, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(3, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(4, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(5, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(6, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(7, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(8, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(9, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(10, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(11, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(12, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(13, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(14, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(15, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(16, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(17, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(18, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(19, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(20, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(21, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(22, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(23, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(24, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(25, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(26, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(27, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(28, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(29, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(30, i.image_uv)
                    SAMPLE_IMAGE_TEXTURE_CASE(31, i.image_uv)
                    default: image_color = _ImageTexture31.Sample(sampler_ImageTexture0, i.image_uv); break;
                }

                float2 rg = unpack_f16x2(i.chroma_packed.x);
                float2 bt = unpack_f16x2(i.chroma_packed.y);
                float3 key_color  = float3(rg.x, rg.y, bt.x);
                float  cutoff     = bt.y;
                float  feathering = f16tof32(i.chroma_extra);
                if (cutoff >= 0.001)
                {
                    float3 diff = image_color.rgb - key_color;
                    float  d    = sqrt(dot(diff, diff));
                    image_color.a *= saturate((d - cutoff) / max(feathering, 0.001));
                }

                float4 final_color = image_color * color;
                final_color.a *= fade;
                clip(final_color.a - _AlphaCutoff);

                return half4(final_color.rgb * final_color.a, final_color.a);
            }
            ENDCG
        }
    }
}

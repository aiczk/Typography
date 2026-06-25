#ifndef TYPOGRAPHY_LAYER_MACROS_INCLUDED
#define TYPOGRAPHY_LAYER_MACROS_INCLUDED

// The Text shader has 32 layer slots, each declaring the same set of uniforms,
// the same load_text_layer_N() function, and the same dispatch case. Without
// codegen this is ~1900 lines of mechanical repetition that all must stay in
// lockstep when adding/removing fields.
//
// These macros consolidate the per-slot pattern so a new field is added in
// exactly two places:
//   1. DEFINE_LAYER_UNIFORMS — declare the uniform
//   2. DEFINE_LAYER_LOADER   — copy uniform → TextLayer struct field
// The Properties block in the .shader file still requires 32 manual entries
// (ShaderLab does not support the preprocessor); a future pass can codegen
// that block from C# if the cost justifies it.
//
// Token pasting (##) joins the slot index N with the property base name:
//   _Position ## N         → _Position5
//   _CurveDataX ## N ## _0 → _CurveDataX5_0
// HLSL follows C++ rules: ## is left-associative, double-paste works.
//
// IMPORTANT:
//   * No `//` comments inside the macro body — the line continuation backslash
//     swallows the rest of the line into the comment.
//   * Field order must match the TextLayer struct field order in the shader.

#define DEFINE_LAYER_UNIFORMS(N) \
    float _Use##N; \
    float4 _Position##N, _Rotation##N, _Scale##N, _Pivot##N; \
    int _WorldSpace##N, _RootIndex##N; \
    float4 _TextColor##N; int _BlendMode##N; \
    int _TypewriterMode##N, _TypewriterDirection##N, _TypewriterGroupBy##N; \
    float _TypewriterSmoothness##N; \
    int _TypewriterCentering##N; float _TypewriterCenterSmooth##N; \
    int _WindowHide##N, _WindowVisible##N, _WindowAnimating##N; \
    float _InProgress##N; \
    float4 _InPosition##N, _InRotation##N, _InScale##N; \
    float _OutProgress##N; \
    float4 _OutPosition##N, _OutRotation##N, _OutScale##N; \
    float _Spacing##N; int _SpacingAnchor##N; \
    int _ShakeGroupBy##N; \
    float4 _CurveDataX##N##_0, _CurveDataX##N##_1; \
    float4 _CurveDataY##N##_0, _CurveDataY##N##_1; \
    float4 _CurveDataZ##N##_0, _CurveDataZ##N##_1; \
    float _CurveIntensity##N, _CurveOffset##N, _CurveSpeed##N, _CurveRotation##N; \
    float4 _CurveCenter##N; \
    int _PathShapeMode##N; \
    float _PathShapeOffset##N, _PathShapeSpeed##N, _PathShapeRotation##N, _PathShapeStanding##N; \
    float4 _PathShapeSize##N; \
    float _ShakeIntensity##N, _ShakeFrequency##N; \
    int _ScatterDirection##N, _ScatterGroupBy##N; float _ScatterProgress##N, _ScatterFade##N; \
    float4 _ScatterDistance##N, _ScatterRotation##N, _ScatterScale##N; \
    int _OutlineMode##N; float _OutlineWidth##N, _OutlineRound##N; float4 _OutlineColor##N; \
    int _NoiseMode##N, _NoiseOctaves##N; \
    float _NoiseIntensity##N, _NoiseScale##N, _NoiseSpeed##N; float4 _NoiseColor##N; \
    int _RepeaterCount##N, _RepeaterStyle##N; \
    float4 _RepeaterPivot##N, _RepeaterColor##N; \
    float4 _RepeaterAbsolutePosition##N, _RepeaterAbsoluteRotation##N, _RepeaterAbsoluteScale##N; \
    float4 _RepeaterIncrementalPosition##N, _RepeaterIncrementalRotation##N, _RepeaterIncrementalScale##N; \
    float4 _LayerTotals##N

#define DEFINE_LAYER_LOADER(N) \
inline TextLayer load_text_layer_##N() \
{ \
    TextLayer L = (TextLayer)0; \
    L.visibility.use = _Use##N; \
    L.transform.position = _Position##N; L.transform.rotation = _Rotation##N; \
    L.transform.scale = _Scale##N; L.transform.pivot = _Pivot##N; \
    L.transform.world_space = _WorldSpace##N; L.transform.root_index = _RootIndex##N; \
    L.appearance.color = _TextColor##N; L.appearance.blend_mode = _BlendMode##N; \
    L.typewriter.mode = _TypewriterMode##N; \
    L.typewriter.direction = _TypewriterDirection##N; \
    L.typewriter.group_by = _TypewriterGroupBy##N; \
    L.typewriter.smoothness = _TypewriterSmoothness##N; \
    L.typewriter.centering = _TypewriterCentering##N; \
    L.typewriter.center_smooth = _TypewriterCenterSmooth##N; \
    L.typewriter.window.hide = _WindowHide##N; \
    L.typewriter.window.visible = _WindowVisible##N; \
    L.typewriter.window.animating = _WindowAnimating##N; \
    L.typewriter.in_phase.progress = _InProgress##N; \
    L.typewriter.in_phase.position = _InPosition##N; \
    L.typewriter.in_phase.rotation = _InRotation##N; \
    L.typewriter.in_phase.scale = _InScale##N; \
    L.typewriter.out_phase.progress = _OutProgress##N; \
    L.typewriter.out_phase.position = _OutPosition##N; \
    L.typewriter.out_phase.rotation = _OutRotation##N; \
    L.typewriter.out_phase.scale = _OutScale##N; \
    L.spacing.spacing = _Spacing##N; L.spacing.anchor = _SpacingAnchor##N; \
    L.curve.x_0 = _CurveDataX##N##_0; L.curve.x_1 = _CurveDataX##N##_1; \
    L.curve.y_0 = _CurveDataY##N##_0; L.curve.y_1 = _CurveDataY##N##_1; \
    L.curve.z_0 = _CurveDataZ##N##_0; L.curve.z_1 = _CurveDataZ##N##_1; \
    L.curve.intensity = _CurveIntensity##N; L.curve.offset = _CurveOffset##N; \
    L.curve.speed = _CurveSpeed##N; L.curve.rotation = _CurveRotation##N; \
    L.curve.center = _CurveCenter##N; \
    L.path_shape.mode = _PathShapeMode##N; \
    L.path_shape.offset = _PathShapeOffset##N; L.path_shape.speed = _PathShapeSpeed##N; \
    L.path_shape.rotation = _PathShapeRotation##N; L.path_shape.standing = _PathShapeStanding##N; \
    L.path_shape.size = _PathShapeSize##N; \
    L.shake.intensity = _ShakeIntensity##N; L.shake.frequency = _ShakeFrequency##N; \
    L.shake.group_by = _ShakeGroupBy##N; \
    L.scatter.direction = _ScatterDirection##N; L.scatter.group_by = _ScatterGroupBy##N; \
    L.scatter.progress = _ScatterProgress##N; L.scatter.fade = _ScatterFade##N; \
    L.scatter.distance = _ScatterDistance##N.xyz; L.scatter.rotation = _ScatterRotation##N.xyz; \
    L.scatter.scale = _ScatterScale##N.xyz; \
    L.outline.mode = _OutlineMode##N; L.outline.width = _OutlineWidth##N; \
    L.outline.round = _OutlineRound##N; L.outline.color = _OutlineColor##N; \
    L.noise.mode = _NoiseMode##N; L.noise.octaves = _NoiseOctaves##N; \
    L.noise.intensity = _NoiseIntensity##N; L.noise.scale = _NoiseScale##N; L.noise.speed = _NoiseSpeed##N; \
    L.noise.color = _NoiseColor##N.rgb; \
    L.repeater.count = _RepeaterCount##N; L.repeater.style = _RepeaterStyle##N; \
    L.repeater.pivot = _RepeaterPivot##N; L.repeater.color = _RepeaterColor##N; \
    L.repeater.absolute_position = _RepeaterAbsolutePosition##N; L.repeater.absolute_rotation = _RepeaterAbsoluteRotation##N; L.repeater.absolute_scale = _RepeaterAbsoluteScale##N; \
    L.repeater.incremental_position = _RepeaterIncrementalPosition##N; L.repeater.incremental_rotation = _RepeaterIncrementalRotation##N; L.repeater.incremental_scale = _RepeaterIncrementalScale##N; \
    L.layout.line_count = (int)_LayerTotals##N.x; L.layout.word_count = (int)_LayerTotals##N.y; \
    L.layout.max_line_width_em = _LayerTotals##N.z; L.layout.text_center_y_em = _LayerTotals##N.w; \
    return L; \
}

#define DISPATCH_LAYER_CASE(N) case N: layer = load_text_layer_##N(); break;

// ImageLayer is flat (no sub-components) so the loader
// is also flatter than the text version. Texture samplers / textures are
// declared separately (Texture2D arrays cannot be macro'd uniformly because
// Unity's `_ST` name uses double-paste).

#define DEFINE_IMAGE_LAYER_UNIFORMS(N) \
    float _ImageUse##N; \
    int _ImageWorldSpace##N, _ImageRootIndex##N; \
    float4 _ImageColor##N, _ImagePosition##N, _ImageRotation##N, _ImageScale##N, _ImagePivot##N; \
    float _ImageFlipbookCols##N, _ImageFlipbookRows##N, _ImageFlipbookSpeed##N; \
    float4 _ImageTexture##N##_ST, _ImageChromaKey##N; \
    float _ImageChromaThreshold##N, _ImageChromaFeathering##N

#define DEFINE_IMAGE_LAYER_LOADER(N) \
inline ImageLayer load_image_layer_##N() \
{ \
    ImageLayer L; \
    L.use = _ImageUse##N; \
    L.color = _ImageColor##N; \
    L.position = _ImagePosition##N; L.rotation = _ImageRotation##N; \
    L.scale = _ImageScale##N; L.pivot = _ImagePivot##N; \
    L.world_space = _ImageWorldSpace##N; L.root_index = _ImageRootIndex##N; \
    L.flipbook_cols = _ImageFlipbookCols##N; L.flipbook_rows = _ImageFlipbookRows##N; \
    L.flipbook_speed = _ImageFlipbookSpeed##N; \
    L.texture_st = _ImageTexture##N##_ST; L.chroma_key = _ImageChromaKey##N; \
    L.chroma_threshold = _ImageChromaThreshold##N; L.chroma_feathering = _ImageChromaFeathering##N; \
    return L; \
}

#define DISPATCH_IMAGE_LAYER_CASE(N) case N: L = load_image_layer_##N(); break;

#define DECLARE_IMAGE_TEXTURE(N) Texture2D _ImageTexture##N
#define SAMPLE_IMAGE_TEXTURE_CASE(N, uv) \
    case N: image_color = _ImageTexture##N.Sample(sampler_ImageTexture0, uv); break;

#endif

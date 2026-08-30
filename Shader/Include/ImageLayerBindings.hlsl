#ifndef TYPOGRAPHY_IMAGE_LAYER_BINDINGS_INCLUDED
#define TYPOGRAPHY_IMAGE_LAYER_BINDINGS_INCLUDED

SamplerState sampler_LinearRepeat;

// <<< AUTOGEN_IMAGE_BINDINGS_BEGIN >>>
//ifex isNotAnimated(_ImageUse0) && _ImageUse0 == 0
float _ImageUse0;
int _ImageWorldSpace0;
int _ImageRootIndex0;
float4 _ImageColor0;
float4 _ImagePosition0;
float4 _ImageRotation0;
float4 _ImageScale0;
float4 _ImagePivot0;
int _ImageFlipbookCols0;
int _ImageFlipbookRows0;
int _ImageFlipbookFrame0;
float _ImageFlipbookSpeed0;
float4 _ImageTexture0_ST;
float4 _ImageChromaKey0;
float _ImageChromaThreshold0;
float _ImageChromaFeathering0;
float _ImageShatterProgress0;
float _ImageShatterShardCount0;
float4 _ImageShatterOrigin0;
float4 _ImageShatterDistance0;
float _ImageShatterRotation0;
float _ImageShatterGravity0;
float _ImageShatterStagger0;
float _ImageShatterFade0;
float _ImageShatterSeed0;
Texture2D _ImageTexture0;

inline ImageLayer load_image_layer_0()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse0;
    L.color = _ImageColor0;
    L.position = _ImagePosition0;
    L.rotation = _ImageRotation0;
    L.scale = _ImageScale0;
    L.pivot = _ImagePivot0;
    L.world_space = _ImageWorldSpace0;
    L.root_index = _ImageRootIndex0;
    L.flipbook_cols = _ImageFlipbookCols0;
    L.flipbook_rows = _ImageFlipbookRows0;
    L.flipbook_frame = _ImageFlipbookFrame0;
    L.flipbook_speed = _ImageFlipbookSpeed0;
    L.texture_st = _ImageTexture0_ST;
    L.chroma_key = _ImageChromaKey0;
    L.chroma_threshold = _ImageChromaThreshold0;
    L.chroma_feathering = _ImageChromaFeathering0;
    L.shatter.progress = _ImageShatterProgress0;
    L.shatter.shard_count = _ImageShatterShardCount0;
    L.shatter.origin = _ImageShatterOrigin0;
    L.shatter.distance = _ImageShatterDistance0.xyz;
    L.shatter.rotation = _ImageShatterRotation0;
    L.shatter.gravity = _ImageShatterGravity0;
    L.shatter.stagger = _ImageShatterStagger0;
    L.shatter.fade = _ImageShatterFade0;
    L.shatter.seed = _ImageShatterSeed0;
    return L;
}

inline float4 sample_image_texture_0(float2 uv)
{
    return _ImageTexture0.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse1) && _ImageUse1 == 0
float _ImageUse1;
int _ImageWorldSpace1;
int _ImageRootIndex1;
float4 _ImageColor1;
float4 _ImagePosition1;
float4 _ImageRotation1;
float4 _ImageScale1;
float4 _ImagePivot1;
int _ImageFlipbookCols1;
int _ImageFlipbookRows1;
int _ImageFlipbookFrame1;
float _ImageFlipbookSpeed1;
float4 _ImageTexture1_ST;
float4 _ImageChromaKey1;
float _ImageChromaThreshold1;
float _ImageChromaFeathering1;
float _ImageShatterProgress1;
float _ImageShatterShardCount1;
float4 _ImageShatterOrigin1;
float4 _ImageShatterDistance1;
float _ImageShatterRotation1;
float _ImageShatterGravity1;
float _ImageShatterStagger1;
float _ImageShatterFade1;
float _ImageShatterSeed1;
Texture2D _ImageTexture1;

inline ImageLayer load_image_layer_1()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse1;
    L.color = _ImageColor1;
    L.position = _ImagePosition1;
    L.rotation = _ImageRotation1;
    L.scale = _ImageScale1;
    L.pivot = _ImagePivot1;
    L.world_space = _ImageWorldSpace1;
    L.root_index = _ImageRootIndex1;
    L.flipbook_cols = _ImageFlipbookCols1;
    L.flipbook_rows = _ImageFlipbookRows1;
    L.flipbook_frame = _ImageFlipbookFrame1;
    L.flipbook_speed = _ImageFlipbookSpeed1;
    L.texture_st = _ImageTexture1_ST;
    L.chroma_key = _ImageChromaKey1;
    L.chroma_threshold = _ImageChromaThreshold1;
    L.chroma_feathering = _ImageChromaFeathering1;
    L.shatter.progress = _ImageShatterProgress1;
    L.shatter.shard_count = _ImageShatterShardCount1;
    L.shatter.origin = _ImageShatterOrigin1;
    L.shatter.distance = _ImageShatterDistance1.xyz;
    L.shatter.rotation = _ImageShatterRotation1;
    L.shatter.gravity = _ImageShatterGravity1;
    L.shatter.stagger = _ImageShatterStagger1;
    L.shatter.fade = _ImageShatterFade1;
    L.shatter.seed = _ImageShatterSeed1;
    return L;
}

inline float4 sample_image_texture_1(float2 uv)
{
    return _ImageTexture1.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse2) && _ImageUse2 == 0
float _ImageUse2;
int _ImageWorldSpace2;
int _ImageRootIndex2;
float4 _ImageColor2;
float4 _ImagePosition2;
float4 _ImageRotation2;
float4 _ImageScale2;
float4 _ImagePivot2;
int _ImageFlipbookCols2;
int _ImageFlipbookRows2;
int _ImageFlipbookFrame2;
float _ImageFlipbookSpeed2;
float4 _ImageTexture2_ST;
float4 _ImageChromaKey2;
float _ImageChromaThreshold2;
float _ImageChromaFeathering2;
float _ImageShatterProgress2;
float _ImageShatterShardCount2;
float4 _ImageShatterOrigin2;
float4 _ImageShatterDistance2;
float _ImageShatterRotation2;
float _ImageShatterGravity2;
float _ImageShatterStagger2;
float _ImageShatterFade2;
float _ImageShatterSeed2;
Texture2D _ImageTexture2;

inline ImageLayer load_image_layer_2()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse2;
    L.color = _ImageColor2;
    L.position = _ImagePosition2;
    L.rotation = _ImageRotation2;
    L.scale = _ImageScale2;
    L.pivot = _ImagePivot2;
    L.world_space = _ImageWorldSpace2;
    L.root_index = _ImageRootIndex2;
    L.flipbook_cols = _ImageFlipbookCols2;
    L.flipbook_rows = _ImageFlipbookRows2;
    L.flipbook_frame = _ImageFlipbookFrame2;
    L.flipbook_speed = _ImageFlipbookSpeed2;
    L.texture_st = _ImageTexture2_ST;
    L.chroma_key = _ImageChromaKey2;
    L.chroma_threshold = _ImageChromaThreshold2;
    L.chroma_feathering = _ImageChromaFeathering2;
    L.shatter.progress = _ImageShatterProgress2;
    L.shatter.shard_count = _ImageShatterShardCount2;
    L.shatter.origin = _ImageShatterOrigin2;
    L.shatter.distance = _ImageShatterDistance2.xyz;
    L.shatter.rotation = _ImageShatterRotation2;
    L.shatter.gravity = _ImageShatterGravity2;
    L.shatter.stagger = _ImageShatterStagger2;
    L.shatter.fade = _ImageShatterFade2;
    L.shatter.seed = _ImageShatterSeed2;
    return L;
}

inline float4 sample_image_texture_2(float2 uv)
{
    return _ImageTexture2.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse3) && _ImageUse3 == 0
float _ImageUse3;
int _ImageWorldSpace3;
int _ImageRootIndex3;
float4 _ImageColor3;
float4 _ImagePosition3;
float4 _ImageRotation3;
float4 _ImageScale3;
float4 _ImagePivot3;
int _ImageFlipbookCols3;
int _ImageFlipbookRows3;
int _ImageFlipbookFrame3;
float _ImageFlipbookSpeed3;
float4 _ImageTexture3_ST;
float4 _ImageChromaKey3;
float _ImageChromaThreshold3;
float _ImageChromaFeathering3;
float _ImageShatterProgress3;
float _ImageShatterShardCount3;
float4 _ImageShatterOrigin3;
float4 _ImageShatterDistance3;
float _ImageShatterRotation3;
float _ImageShatterGravity3;
float _ImageShatterStagger3;
float _ImageShatterFade3;
float _ImageShatterSeed3;
Texture2D _ImageTexture3;

inline ImageLayer load_image_layer_3()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse3;
    L.color = _ImageColor3;
    L.position = _ImagePosition3;
    L.rotation = _ImageRotation3;
    L.scale = _ImageScale3;
    L.pivot = _ImagePivot3;
    L.world_space = _ImageWorldSpace3;
    L.root_index = _ImageRootIndex3;
    L.flipbook_cols = _ImageFlipbookCols3;
    L.flipbook_rows = _ImageFlipbookRows3;
    L.flipbook_frame = _ImageFlipbookFrame3;
    L.flipbook_speed = _ImageFlipbookSpeed3;
    L.texture_st = _ImageTexture3_ST;
    L.chroma_key = _ImageChromaKey3;
    L.chroma_threshold = _ImageChromaThreshold3;
    L.chroma_feathering = _ImageChromaFeathering3;
    L.shatter.progress = _ImageShatterProgress3;
    L.shatter.shard_count = _ImageShatterShardCount3;
    L.shatter.origin = _ImageShatterOrigin3;
    L.shatter.distance = _ImageShatterDistance3.xyz;
    L.shatter.rotation = _ImageShatterRotation3;
    L.shatter.gravity = _ImageShatterGravity3;
    L.shatter.stagger = _ImageShatterStagger3;
    L.shatter.fade = _ImageShatterFade3;
    L.shatter.seed = _ImageShatterSeed3;
    return L;
}

inline float4 sample_image_texture_3(float2 uv)
{
    return _ImageTexture3.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse4) && _ImageUse4 == 0
float _ImageUse4;
int _ImageWorldSpace4;
int _ImageRootIndex4;
float4 _ImageColor4;
float4 _ImagePosition4;
float4 _ImageRotation4;
float4 _ImageScale4;
float4 _ImagePivot4;
int _ImageFlipbookCols4;
int _ImageFlipbookRows4;
int _ImageFlipbookFrame4;
float _ImageFlipbookSpeed4;
float4 _ImageTexture4_ST;
float4 _ImageChromaKey4;
float _ImageChromaThreshold4;
float _ImageChromaFeathering4;
float _ImageShatterProgress4;
float _ImageShatterShardCount4;
float4 _ImageShatterOrigin4;
float4 _ImageShatterDistance4;
float _ImageShatterRotation4;
float _ImageShatterGravity4;
float _ImageShatterStagger4;
float _ImageShatterFade4;
float _ImageShatterSeed4;
Texture2D _ImageTexture4;

inline ImageLayer load_image_layer_4()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse4;
    L.color = _ImageColor4;
    L.position = _ImagePosition4;
    L.rotation = _ImageRotation4;
    L.scale = _ImageScale4;
    L.pivot = _ImagePivot4;
    L.world_space = _ImageWorldSpace4;
    L.root_index = _ImageRootIndex4;
    L.flipbook_cols = _ImageFlipbookCols4;
    L.flipbook_rows = _ImageFlipbookRows4;
    L.flipbook_frame = _ImageFlipbookFrame4;
    L.flipbook_speed = _ImageFlipbookSpeed4;
    L.texture_st = _ImageTexture4_ST;
    L.chroma_key = _ImageChromaKey4;
    L.chroma_threshold = _ImageChromaThreshold4;
    L.chroma_feathering = _ImageChromaFeathering4;
    L.shatter.progress = _ImageShatterProgress4;
    L.shatter.shard_count = _ImageShatterShardCount4;
    L.shatter.origin = _ImageShatterOrigin4;
    L.shatter.distance = _ImageShatterDistance4.xyz;
    L.shatter.rotation = _ImageShatterRotation4;
    L.shatter.gravity = _ImageShatterGravity4;
    L.shatter.stagger = _ImageShatterStagger4;
    L.shatter.fade = _ImageShatterFade4;
    L.shatter.seed = _ImageShatterSeed4;
    return L;
}

inline float4 sample_image_texture_4(float2 uv)
{
    return _ImageTexture4.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse5) && _ImageUse5 == 0
float _ImageUse5;
int _ImageWorldSpace5;
int _ImageRootIndex5;
float4 _ImageColor5;
float4 _ImagePosition5;
float4 _ImageRotation5;
float4 _ImageScale5;
float4 _ImagePivot5;
int _ImageFlipbookCols5;
int _ImageFlipbookRows5;
int _ImageFlipbookFrame5;
float _ImageFlipbookSpeed5;
float4 _ImageTexture5_ST;
float4 _ImageChromaKey5;
float _ImageChromaThreshold5;
float _ImageChromaFeathering5;
float _ImageShatterProgress5;
float _ImageShatterShardCount5;
float4 _ImageShatterOrigin5;
float4 _ImageShatterDistance5;
float _ImageShatterRotation5;
float _ImageShatterGravity5;
float _ImageShatterStagger5;
float _ImageShatterFade5;
float _ImageShatterSeed5;
Texture2D _ImageTexture5;

inline ImageLayer load_image_layer_5()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse5;
    L.color = _ImageColor5;
    L.position = _ImagePosition5;
    L.rotation = _ImageRotation5;
    L.scale = _ImageScale5;
    L.pivot = _ImagePivot5;
    L.world_space = _ImageWorldSpace5;
    L.root_index = _ImageRootIndex5;
    L.flipbook_cols = _ImageFlipbookCols5;
    L.flipbook_rows = _ImageFlipbookRows5;
    L.flipbook_frame = _ImageFlipbookFrame5;
    L.flipbook_speed = _ImageFlipbookSpeed5;
    L.texture_st = _ImageTexture5_ST;
    L.chroma_key = _ImageChromaKey5;
    L.chroma_threshold = _ImageChromaThreshold5;
    L.chroma_feathering = _ImageChromaFeathering5;
    L.shatter.progress = _ImageShatterProgress5;
    L.shatter.shard_count = _ImageShatterShardCount5;
    L.shatter.origin = _ImageShatterOrigin5;
    L.shatter.distance = _ImageShatterDistance5.xyz;
    L.shatter.rotation = _ImageShatterRotation5;
    L.shatter.gravity = _ImageShatterGravity5;
    L.shatter.stagger = _ImageShatterStagger5;
    L.shatter.fade = _ImageShatterFade5;
    L.shatter.seed = _ImageShatterSeed5;
    return L;
}

inline float4 sample_image_texture_5(float2 uv)
{
    return _ImageTexture5.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse6) && _ImageUse6 == 0
float _ImageUse6;
int _ImageWorldSpace6;
int _ImageRootIndex6;
float4 _ImageColor6;
float4 _ImagePosition6;
float4 _ImageRotation6;
float4 _ImageScale6;
float4 _ImagePivot6;
int _ImageFlipbookCols6;
int _ImageFlipbookRows6;
int _ImageFlipbookFrame6;
float _ImageFlipbookSpeed6;
float4 _ImageTexture6_ST;
float4 _ImageChromaKey6;
float _ImageChromaThreshold6;
float _ImageChromaFeathering6;
float _ImageShatterProgress6;
float _ImageShatterShardCount6;
float4 _ImageShatterOrigin6;
float4 _ImageShatterDistance6;
float _ImageShatterRotation6;
float _ImageShatterGravity6;
float _ImageShatterStagger6;
float _ImageShatterFade6;
float _ImageShatterSeed6;
Texture2D _ImageTexture6;

inline ImageLayer load_image_layer_6()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse6;
    L.color = _ImageColor6;
    L.position = _ImagePosition6;
    L.rotation = _ImageRotation6;
    L.scale = _ImageScale6;
    L.pivot = _ImagePivot6;
    L.world_space = _ImageWorldSpace6;
    L.root_index = _ImageRootIndex6;
    L.flipbook_cols = _ImageFlipbookCols6;
    L.flipbook_rows = _ImageFlipbookRows6;
    L.flipbook_frame = _ImageFlipbookFrame6;
    L.flipbook_speed = _ImageFlipbookSpeed6;
    L.texture_st = _ImageTexture6_ST;
    L.chroma_key = _ImageChromaKey6;
    L.chroma_threshold = _ImageChromaThreshold6;
    L.chroma_feathering = _ImageChromaFeathering6;
    L.shatter.progress = _ImageShatterProgress6;
    L.shatter.shard_count = _ImageShatterShardCount6;
    L.shatter.origin = _ImageShatterOrigin6;
    L.shatter.distance = _ImageShatterDistance6.xyz;
    L.shatter.rotation = _ImageShatterRotation6;
    L.shatter.gravity = _ImageShatterGravity6;
    L.shatter.stagger = _ImageShatterStagger6;
    L.shatter.fade = _ImageShatterFade6;
    L.shatter.seed = _ImageShatterSeed6;
    return L;
}

inline float4 sample_image_texture_6(float2 uv)
{
    return _ImageTexture6.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse7) && _ImageUse7 == 0
float _ImageUse7;
int _ImageWorldSpace7;
int _ImageRootIndex7;
float4 _ImageColor7;
float4 _ImagePosition7;
float4 _ImageRotation7;
float4 _ImageScale7;
float4 _ImagePivot7;
int _ImageFlipbookCols7;
int _ImageFlipbookRows7;
int _ImageFlipbookFrame7;
float _ImageFlipbookSpeed7;
float4 _ImageTexture7_ST;
float4 _ImageChromaKey7;
float _ImageChromaThreshold7;
float _ImageChromaFeathering7;
float _ImageShatterProgress7;
float _ImageShatterShardCount7;
float4 _ImageShatterOrigin7;
float4 _ImageShatterDistance7;
float _ImageShatterRotation7;
float _ImageShatterGravity7;
float _ImageShatterStagger7;
float _ImageShatterFade7;
float _ImageShatterSeed7;
Texture2D _ImageTexture7;

inline ImageLayer load_image_layer_7()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse7;
    L.color = _ImageColor7;
    L.position = _ImagePosition7;
    L.rotation = _ImageRotation7;
    L.scale = _ImageScale7;
    L.pivot = _ImagePivot7;
    L.world_space = _ImageWorldSpace7;
    L.root_index = _ImageRootIndex7;
    L.flipbook_cols = _ImageFlipbookCols7;
    L.flipbook_rows = _ImageFlipbookRows7;
    L.flipbook_frame = _ImageFlipbookFrame7;
    L.flipbook_speed = _ImageFlipbookSpeed7;
    L.texture_st = _ImageTexture7_ST;
    L.chroma_key = _ImageChromaKey7;
    L.chroma_threshold = _ImageChromaThreshold7;
    L.chroma_feathering = _ImageChromaFeathering7;
    L.shatter.progress = _ImageShatterProgress7;
    L.shatter.shard_count = _ImageShatterShardCount7;
    L.shatter.origin = _ImageShatterOrigin7;
    L.shatter.distance = _ImageShatterDistance7.xyz;
    L.shatter.rotation = _ImageShatterRotation7;
    L.shatter.gravity = _ImageShatterGravity7;
    L.shatter.stagger = _ImageShatterStagger7;
    L.shatter.fade = _ImageShatterFade7;
    L.shatter.seed = _ImageShatterSeed7;
    return L;
}

inline float4 sample_image_texture_7(float2 uv)
{
    return _ImageTexture7.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse8) && _ImageUse8 == 0
float _ImageUse8;
int _ImageWorldSpace8;
int _ImageRootIndex8;
float4 _ImageColor8;
float4 _ImagePosition8;
float4 _ImageRotation8;
float4 _ImageScale8;
float4 _ImagePivot8;
int _ImageFlipbookCols8;
int _ImageFlipbookRows8;
int _ImageFlipbookFrame8;
float _ImageFlipbookSpeed8;
float4 _ImageTexture8_ST;
float4 _ImageChromaKey8;
float _ImageChromaThreshold8;
float _ImageChromaFeathering8;
float _ImageShatterProgress8;
float _ImageShatterShardCount8;
float4 _ImageShatterOrigin8;
float4 _ImageShatterDistance8;
float _ImageShatterRotation8;
float _ImageShatterGravity8;
float _ImageShatterStagger8;
float _ImageShatterFade8;
float _ImageShatterSeed8;
Texture2D _ImageTexture8;

inline ImageLayer load_image_layer_8()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse8;
    L.color = _ImageColor8;
    L.position = _ImagePosition8;
    L.rotation = _ImageRotation8;
    L.scale = _ImageScale8;
    L.pivot = _ImagePivot8;
    L.world_space = _ImageWorldSpace8;
    L.root_index = _ImageRootIndex8;
    L.flipbook_cols = _ImageFlipbookCols8;
    L.flipbook_rows = _ImageFlipbookRows8;
    L.flipbook_frame = _ImageFlipbookFrame8;
    L.flipbook_speed = _ImageFlipbookSpeed8;
    L.texture_st = _ImageTexture8_ST;
    L.chroma_key = _ImageChromaKey8;
    L.chroma_threshold = _ImageChromaThreshold8;
    L.chroma_feathering = _ImageChromaFeathering8;
    L.shatter.progress = _ImageShatterProgress8;
    L.shatter.shard_count = _ImageShatterShardCount8;
    L.shatter.origin = _ImageShatterOrigin8;
    L.shatter.distance = _ImageShatterDistance8.xyz;
    L.shatter.rotation = _ImageShatterRotation8;
    L.shatter.gravity = _ImageShatterGravity8;
    L.shatter.stagger = _ImageShatterStagger8;
    L.shatter.fade = _ImageShatterFade8;
    L.shatter.seed = _ImageShatterSeed8;
    return L;
}

inline float4 sample_image_texture_8(float2 uv)
{
    return _ImageTexture8.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse9) && _ImageUse9 == 0
float _ImageUse9;
int _ImageWorldSpace9;
int _ImageRootIndex9;
float4 _ImageColor9;
float4 _ImagePosition9;
float4 _ImageRotation9;
float4 _ImageScale9;
float4 _ImagePivot9;
int _ImageFlipbookCols9;
int _ImageFlipbookRows9;
int _ImageFlipbookFrame9;
float _ImageFlipbookSpeed9;
float4 _ImageTexture9_ST;
float4 _ImageChromaKey9;
float _ImageChromaThreshold9;
float _ImageChromaFeathering9;
float _ImageShatterProgress9;
float _ImageShatterShardCount9;
float4 _ImageShatterOrigin9;
float4 _ImageShatterDistance9;
float _ImageShatterRotation9;
float _ImageShatterGravity9;
float _ImageShatterStagger9;
float _ImageShatterFade9;
float _ImageShatterSeed9;
Texture2D _ImageTexture9;

inline ImageLayer load_image_layer_9()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse9;
    L.color = _ImageColor9;
    L.position = _ImagePosition9;
    L.rotation = _ImageRotation9;
    L.scale = _ImageScale9;
    L.pivot = _ImagePivot9;
    L.world_space = _ImageWorldSpace9;
    L.root_index = _ImageRootIndex9;
    L.flipbook_cols = _ImageFlipbookCols9;
    L.flipbook_rows = _ImageFlipbookRows9;
    L.flipbook_frame = _ImageFlipbookFrame9;
    L.flipbook_speed = _ImageFlipbookSpeed9;
    L.texture_st = _ImageTexture9_ST;
    L.chroma_key = _ImageChromaKey9;
    L.chroma_threshold = _ImageChromaThreshold9;
    L.chroma_feathering = _ImageChromaFeathering9;
    L.shatter.progress = _ImageShatterProgress9;
    L.shatter.shard_count = _ImageShatterShardCount9;
    L.shatter.origin = _ImageShatterOrigin9;
    L.shatter.distance = _ImageShatterDistance9.xyz;
    L.shatter.rotation = _ImageShatterRotation9;
    L.shatter.gravity = _ImageShatterGravity9;
    L.shatter.stagger = _ImageShatterStagger9;
    L.shatter.fade = _ImageShatterFade9;
    L.shatter.seed = _ImageShatterSeed9;
    return L;
}

inline float4 sample_image_texture_9(float2 uv)
{
    return _ImageTexture9.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse10) && _ImageUse10 == 0
float _ImageUse10;
int _ImageWorldSpace10;
int _ImageRootIndex10;
float4 _ImageColor10;
float4 _ImagePosition10;
float4 _ImageRotation10;
float4 _ImageScale10;
float4 _ImagePivot10;
int _ImageFlipbookCols10;
int _ImageFlipbookRows10;
int _ImageFlipbookFrame10;
float _ImageFlipbookSpeed10;
float4 _ImageTexture10_ST;
float4 _ImageChromaKey10;
float _ImageChromaThreshold10;
float _ImageChromaFeathering10;
float _ImageShatterProgress10;
float _ImageShatterShardCount10;
float4 _ImageShatterOrigin10;
float4 _ImageShatterDistance10;
float _ImageShatterRotation10;
float _ImageShatterGravity10;
float _ImageShatterStagger10;
float _ImageShatterFade10;
float _ImageShatterSeed10;
Texture2D _ImageTexture10;

inline ImageLayer load_image_layer_10()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse10;
    L.color = _ImageColor10;
    L.position = _ImagePosition10;
    L.rotation = _ImageRotation10;
    L.scale = _ImageScale10;
    L.pivot = _ImagePivot10;
    L.world_space = _ImageWorldSpace10;
    L.root_index = _ImageRootIndex10;
    L.flipbook_cols = _ImageFlipbookCols10;
    L.flipbook_rows = _ImageFlipbookRows10;
    L.flipbook_frame = _ImageFlipbookFrame10;
    L.flipbook_speed = _ImageFlipbookSpeed10;
    L.texture_st = _ImageTexture10_ST;
    L.chroma_key = _ImageChromaKey10;
    L.chroma_threshold = _ImageChromaThreshold10;
    L.chroma_feathering = _ImageChromaFeathering10;
    L.shatter.progress = _ImageShatterProgress10;
    L.shatter.shard_count = _ImageShatterShardCount10;
    L.shatter.origin = _ImageShatterOrigin10;
    L.shatter.distance = _ImageShatterDistance10.xyz;
    L.shatter.rotation = _ImageShatterRotation10;
    L.shatter.gravity = _ImageShatterGravity10;
    L.shatter.stagger = _ImageShatterStagger10;
    L.shatter.fade = _ImageShatterFade10;
    L.shatter.seed = _ImageShatterSeed10;
    return L;
}

inline float4 sample_image_texture_10(float2 uv)
{
    return _ImageTexture10.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse11) && _ImageUse11 == 0
float _ImageUse11;
int _ImageWorldSpace11;
int _ImageRootIndex11;
float4 _ImageColor11;
float4 _ImagePosition11;
float4 _ImageRotation11;
float4 _ImageScale11;
float4 _ImagePivot11;
int _ImageFlipbookCols11;
int _ImageFlipbookRows11;
int _ImageFlipbookFrame11;
float _ImageFlipbookSpeed11;
float4 _ImageTexture11_ST;
float4 _ImageChromaKey11;
float _ImageChromaThreshold11;
float _ImageChromaFeathering11;
float _ImageShatterProgress11;
float _ImageShatterShardCount11;
float4 _ImageShatterOrigin11;
float4 _ImageShatterDistance11;
float _ImageShatterRotation11;
float _ImageShatterGravity11;
float _ImageShatterStagger11;
float _ImageShatterFade11;
float _ImageShatterSeed11;
Texture2D _ImageTexture11;

inline ImageLayer load_image_layer_11()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse11;
    L.color = _ImageColor11;
    L.position = _ImagePosition11;
    L.rotation = _ImageRotation11;
    L.scale = _ImageScale11;
    L.pivot = _ImagePivot11;
    L.world_space = _ImageWorldSpace11;
    L.root_index = _ImageRootIndex11;
    L.flipbook_cols = _ImageFlipbookCols11;
    L.flipbook_rows = _ImageFlipbookRows11;
    L.flipbook_frame = _ImageFlipbookFrame11;
    L.flipbook_speed = _ImageFlipbookSpeed11;
    L.texture_st = _ImageTexture11_ST;
    L.chroma_key = _ImageChromaKey11;
    L.chroma_threshold = _ImageChromaThreshold11;
    L.chroma_feathering = _ImageChromaFeathering11;
    L.shatter.progress = _ImageShatterProgress11;
    L.shatter.shard_count = _ImageShatterShardCount11;
    L.shatter.origin = _ImageShatterOrigin11;
    L.shatter.distance = _ImageShatterDistance11.xyz;
    L.shatter.rotation = _ImageShatterRotation11;
    L.shatter.gravity = _ImageShatterGravity11;
    L.shatter.stagger = _ImageShatterStagger11;
    L.shatter.fade = _ImageShatterFade11;
    L.shatter.seed = _ImageShatterSeed11;
    return L;
}

inline float4 sample_image_texture_11(float2 uv)
{
    return _ImageTexture11.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse12) && _ImageUse12 == 0
float _ImageUse12;
int _ImageWorldSpace12;
int _ImageRootIndex12;
float4 _ImageColor12;
float4 _ImagePosition12;
float4 _ImageRotation12;
float4 _ImageScale12;
float4 _ImagePivot12;
int _ImageFlipbookCols12;
int _ImageFlipbookRows12;
int _ImageFlipbookFrame12;
float _ImageFlipbookSpeed12;
float4 _ImageTexture12_ST;
float4 _ImageChromaKey12;
float _ImageChromaThreshold12;
float _ImageChromaFeathering12;
float _ImageShatterProgress12;
float _ImageShatterShardCount12;
float4 _ImageShatterOrigin12;
float4 _ImageShatterDistance12;
float _ImageShatterRotation12;
float _ImageShatterGravity12;
float _ImageShatterStagger12;
float _ImageShatterFade12;
float _ImageShatterSeed12;
Texture2D _ImageTexture12;

inline ImageLayer load_image_layer_12()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse12;
    L.color = _ImageColor12;
    L.position = _ImagePosition12;
    L.rotation = _ImageRotation12;
    L.scale = _ImageScale12;
    L.pivot = _ImagePivot12;
    L.world_space = _ImageWorldSpace12;
    L.root_index = _ImageRootIndex12;
    L.flipbook_cols = _ImageFlipbookCols12;
    L.flipbook_rows = _ImageFlipbookRows12;
    L.flipbook_frame = _ImageFlipbookFrame12;
    L.flipbook_speed = _ImageFlipbookSpeed12;
    L.texture_st = _ImageTexture12_ST;
    L.chroma_key = _ImageChromaKey12;
    L.chroma_threshold = _ImageChromaThreshold12;
    L.chroma_feathering = _ImageChromaFeathering12;
    L.shatter.progress = _ImageShatterProgress12;
    L.shatter.shard_count = _ImageShatterShardCount12;
    L.shatter.origin = _ImageShatterOrigin12;
    L.shatter.distance = _ImageShatterDistance12.xyz;
    L.shatter.rotation = _ImageShatterRotation12;
    L.shatter.gravity = _ImageShatterGravity12;
    L.shatter.stagger = _ImageShatterStagger12;
    L.shatter.fade = _ImageShatterFade12;
    L.shatter.seed = _ImageShatterSeed12;
    return L;
}

inline float4 sample_image_texture_12(float2 uv)
{
    return _ImageTexture12.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse13) && _ImageUse13 == 0
float _ImageUse13;
int _ImageWorldSpace13;
int _ImageRootIndex13;
float4 _ImageColor13;
float4 _ImagePosition13;
float4 _ImageRotation13;
float4 _ImageScale13;
float4 _ImagePivot13;
int _ImageFlipbookCols13;
int _ImageFlipbookRows13;
int _ImageFlipbookFrame13;
float _ImageFlipbookSpeed13;
float4 _ImageTexture13_ST;
float4 _ImageChromaKey13;
float _ImageChromaThreshold13;
float _ImageChromaFeathering13;
float _ImageShatterProgress13;
float _ImageShatterShardCount13;
float4 _ImageShatterOrigin13;
float4 _ImageShatterDistance13;
float _ImageShatterRotation13;
float _ImageShatterGravity13;
float _ImageShatterStagger13;
float _ImageShatterFade13;
float _ImageShatterSeed13;
Texture2D _ImageTexture13;

inline ImageLayer load_image_layer_13()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse13;
    L.color = _ImageColor13;
    L.position = _ImagePosition13;
    L.rotation = _ImageRotation13;
    L.scale = _ImageScale13;
    L.pivot = _ImagePivot13;
    L.world_space = _ImageWorldSpace13;
    L.root_index = _ImageRootIndex13;
    L.flipbook_cols = _ImageFlipbookCols13;
    L.flipbook_rows = _ImageFlipbookRows13;
    L.flipbook_frame = _ImageFlipbookFrame13;
    L.flipbook_speed = _ImageFlipbookSpeed13;
    L.texture_st = _ImageTexture13_ST;
    L.chroma_key = _ImageChromaKey13;
    L.chroma_threshold = _ImageChromaThreshold13;
    L.chroma_feathering = _ImageChromaFeathering13;
    L.shatter.progress = _ImageShatterProgress13;
    L.shatter.shard_count = _ImageShatterShardCount13;
    L.shatter.origin = _ImageShatterOrigin13;
    L.shatter.distance = _ImageShatterDistance13.xyz;
    L.shatter.rotation = _ImageShatterRotation13;
    L.shatter.gravity = _ImageShatterGravity13;
    L.shatter.stagger = _ImageShatterStagger13;
    L.shatter.fade = _ImageShatterFade13;
    L.shatter.seed = _ImageShatterSeed13;
    return L;
}

inline float4 sample_image_texture_13(float2 uv)
{
    return _ImageTexture13.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse14) && _ImageUse14 == 0
float _ImageUse14;
int _ImageWorldSpace14;
int _ImageRootIndex14;
float4 _ImageColor14;
float4 _ImagePosition14;
float4 _ImageRotation14;
float4 _ImageScale14;
float4 _ImagePivot14;
int _ImageFlipbookCols14;
int _ImageFlipbookRows14;
int _ImageFlipbookFrame14;
float _ImageFlipbookSpeed14;
float4 _ImageTexture14_ST;
float4 _ImageChromaKey14;
float _ImageChromaThreshold14;
float _ImageChromaFeathering14;
float _ImageShatterProgress14;
float _ImageShatterShardCount14;
float4 _ImageShatterOrigin14;
float4 _ImageShatterDistance14;
float _ImageShatterRotation14;
float _ImageShatterGravity14;
float _ImageShatterStagger14;
float _ImageShatterFade14;
float _ImageShatterSeed14;
Texture2D _ImageTexture14;

inline ImageLayer load_image_layer_14()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse14;
    L.color = _ImageColor14;
    L.position = _ImagePosition14;
    L.rotation = _ImageRotation14;
    L.scale = _ImageScale14;
    L.pivot = _ImagePivot14;
    L.world_space = _ImageWorldSpace14;
    L.root_index = _ImageRootIndex14;
    L.flipbook_cols = _ImageFlipbookCols14;
    L.flipbook_rows = _ImageFlipbookRows14;
    L.flipbook_frame = _ImageFlipbookFrame14;
    L.flipbook_speed = _ImageFlipbookSpeed14;
    L.texture_st = _ImageTexture14_ST;
    L.chroma_key = _ImageChromaKey14;
    L.chroma_threshold = _ImageChromaThreshold14;
    L.chroma_feathering = _ImageChromaFeathering14;
    L.shatter.progress = _ImageShatterProgress14;
    L.shatter.shard_count = _ImageShatterShardCount14;
    L.shatter.origin = _ImageShatterOrigin14;
    L.shatter.distance = _ImageShatterDistance14.xyz;
    L.shatter.rotation = _ImageShatterRotation14;
    L.shatter.gravity = _ImageShatterGravity14;
    L.shatter.stagger = _ImageShatterStagger14;
    L.shatter.fade = _ImageShatterFade14;
    L.shatter.seed = _ImageShatterSeed14;
    return L;
}

inline float4 sample_image_texture_14(float2 uv)
{
    return _ImageTexture14.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse15) && _ImageUse15 == 0
float _ImageUse15;
int _ImageWorldSpace15;
int _ImageRootIndex15;
float4 _ImageColor15;
float4 _ImagePosition15;
float4 _ImageRotation15;
float4 _ImageScale15;
float4 _ImagePivot15;
int _ImageFlipbookCols15;
int _ImageFlipbookRows15;
int _ImageFlipbookFrame15;
float _ImageFlipbookSpeed15;
float4 _ImageTexture15_ST;
float4 _ImageChromaKey15;
float _ImageChromaThreshold15;
float _ImageChromaFeathering15;
float _ImageShatterProgress15;
float _ImageShatterShardCount15;
float4 _ImageShatterOrigin15;
float4 _ImageShatterDistance15;
float _ImageShatterRotation15;
float _ImageShatterGravity15;
float _ImageShatterStagger15;
float _ImageShatterFade15;
float _ImageShatterSeed15;
Texture2D _ImageTexture15;

inline ImageLayer load_image_layer_15()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse15;
    L.color = _ImageColor15;
    L.position = _ImagePosition15;
    L.rotation = _ImageRotation15;
    L.scale = _ImageScale15;
    L.pivot = _ImagePivot15;
    L.world_space = _ImageWorldSpace15;
    L.root_index = _ImageRootIndex15;
    L.flipbook_cols = _ImageFlipbookCols15;
    L.flipbook_rows = _ImageFlipbookRows15;
    L.flipbook_frame = _ImageFlipbookFrame15;
    L.flipbook_speed = _ImageFlipbookSpeed15;
    L.texture_st = _ImageTexture15_ST;
    L.chroma_key = _ImageChromaKey15;
    L.chroma_threshold = _ImageChromaThreshold15;
    L.chroma_feathering = _ImageChromaFeathering15;
    L.shatter.progress = _ImageShatterProgress15;
    L.shatter.shard_count = _ImageShatterShardCount15;
    L.shatter.origin = _ImageShatterOrigin15;
    L.shatter.distance = _ImageShatterDistance15.xyz;
    L.shatter.rotation = _ImageShatterRotation15;
    L.shatter.gravity = _ImageShatterGravity15;
    L.shatter.stagger = _ImageShatterStagger15;
    L.shatter.fade = _ImageShatterFade15;
    L.shatter.seed = _ImageShatterSeed15;
    return L;
}

inline float4 sample_image_texture_15(float2 uv)
{
    return _ImageTexture15.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse16) && _ImageUse16 == 0
float _ImageUse16;
int _ImageWorldSpace16;
int _ImageRootIndex16;
float4 _ImageColor16;
float4 _ImagePosition16;
float4 _ImageRotation16;
float4 _ImageScale16;
float4 _ImagePivot16;
int _ImageFlipbookCols16;
int _ImageFlipbookRows16;
int _ImageFlipbookFrame16;
float _ImageFlipbookSpeed16;
float4 _ImageTexture16_ST;
float4 _ImageChromaKey16;
float _ImageChromaThreshold16;
float _ImageChromaFeathering16;
float _ImageShatterProgress16;
float _ImageShatterShardCount16;
float4 _ImageShatterOrigin16;
float4 _ImageShatterDistance16;
float _ImageShatterRotation16;
float _ImageShatterGravity16;
float _ImageShatterStagger16;
float _ImageShatterFade16;
float _ImageShatterSeed16;
Texture2D _ImageTexture16;

inline ImageLayer load_image_layer_16()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse16;
    L.color = _ImageColor16;
    L.position = _ImagePosition16;
    L.rotation = _ImageRotation16;
    L.scale = _ImageScale16;
    L.pivot = _ImagePivot16;
    L.world_space = _ImageWorldSpace16;
    L.root_index = _ImageRootIndex16;
    L.flipbook_cols = _ImageFlipbookCols16;
    L.flipbook_rows = _ImageFlipbookRows16;
    L.flipbook_frame = _ImageFlipbookFrame16;
    L.flipbook_speed = _ImageFlipbookSpeed16;
    L.texture_st = _ImageTexture16_ST;
    L.chroma_key = _ImageChromaKey16;
    L.chroma_threshold = _ImageChromaThreshold16;
    L.chroma_feathering = _ImageChromaFeathering16;
    L.shatter.progress = _ImageShatterProgress16;
    L.shatter.shard_count = _ImageShatterShardCount16;
    L.shatter.origin = _ImageShatterOrigin16;
    L.shatter.distance = _ImageShatterDistance16.xyz;
    L.shatter.rotation = _ImageShatterRotation16;
    L.shatter.gravity = _ImageShatterGravity16;
    L.shatter.stagger = _ImageShatterStagger16;
    L.shatter.fade = _ImageShatterFade16;
    L.shatter.seed = _ImageShatterSeed16;
    return L;
}

inline float4 sample_image_texture_16(float2 uv)
{
    return _ImageTexture16.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse17) && _ImageUse17 == 0
float _ImageUse17;
int _ImageWorldSpace17;
int _ImageRootIndex17;
float4 _ImageColor17;
float4 _ImagePosition17;
float4 _ImageRotation17;
float4 _ImageScale17;
float4 _ImagePivot17;
int _ImageFlipbookCols17;
int _ImageFlipbookRows17;
int _ImageFlipbookFrame17;
float _ImageFlipbookSpeed17;
float4 _ImageTexture17_ST;
float4 _ImageChromaKey17;
float _ImageChromaThreshold17;
float _ImageChromaFeathering17;
float _ImageShatterProgress17;
float _ImageShatterShardCount17;
float4 _ImageShatterOrigin17;
float4 _ImageShatterDistance17;
float _ImageShatterRotation17;
float _ImageShatterGravity17;
float _ImageShatterStagger17;
float _ImageShatterFade17;
float _ImageShatterSeed17;
Texture2D _ImageTexture17;

inline ImageLayer load_image_layer_17()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse17;
    L.color = _ImageColor17;
    L.position = _ImagePosition17;
    L.rotation = _ImageRotation17;
    L.scale = _ImageScale17;
    L.pivot = _ImagePivot17;
    L.world_space = _ImageWorldSpace17;
    L.root_index = _ImageRootIndex17;
    L.flipbook_cols = _ImageFlipbookCols17;
    L.flipbook_rows = _ImageFlipbookRows17;
    L.flipbook_frame = _ImageFlipbookFrame17;
    L.flipbook_speed = _ImageFlipbookSpeed17;
    L.texture_st = _ImageTexture17_ST;
    L.chroma_key = _ImageChromaKey17;
    L.chroma_threshold = _ImageChromaThreshold17;
    L.chroma_feathering = _ImageChromaFeathering17;
    L.shatter.progress = _ImageShatterProgress17;
    L.shatter.shard_count = _ImageShatterShardCount17;
    L.shatter.origin = _ImageShatterOrigin17;
    L.shatter.distance = _ImageShatterDistance17.xyz;
    L.shatter.rotation = _ImageShatterRotation17;
    L.shatter.gravity = _ImageShatterGravity17;
    L.shatter.stagger = _ImageShatterStagger17;
    L.shatter.fade = _ImageShatterFade17;
    L.shatter.seed = _ImageShatterSeed17;
    return L;
}

inline float4 sample_image_texture_17(float2 uv)
{
    return _ImageTexture17.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse18) && _ImageUse18 == 0
float _ImageUse18;
int _ImageWorldSpace18;
int _ImageRootIndex18;
float4 _ImageColor18;
float4 _ImagePosition18;
float4 _ImageRotation18;
float4 _ImageScale18;
float4 _ImagePivot18;
int _ImageFlipbookCols18;
int _ImageFlipbookRows18;
int _ImageFlipbookFrame18;
float _ImageFlipbookSpeed18;
float4 _ImageTexture18_ST;
float4 _ImageChromaKey18;
float _ImageChromaThreshold18;
float _ImageChromaFeathering18;
float _ImageShatterProgress18;
float _ImageShatterShardCount18;
float4 _ImageShatterOrigin18;
float4 _ImageShatterDistance18;
float _ImageShatterRotation18;
float _ImageShatterGravity18;
float _ImageShatterStagger18;
float _ImageShatterFade18;
float _ImageShatterSeed18;
Texture2D _ImageTexture18;

inline ImageLayer load_image_layer_18()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse18;
    L.color = _ImageColor18;
    L.position = _ImagePosition18;
    L.rotation = _ImageRotation18;
    L.scale = _ImageScale18;
    L.pivot = _ImagePivot18;
    L.world_space = _ImageWorldSpace18;
    L.root_index = _ImageRootIndex18;
    L.flipbook_cols = _ImageFlipbookCols18;
    L.flipbook_rows = _ImageFlipbookRows18;
    L.flipbook_frame = _ImageFlipbookFrame18;
    L.flipbook_speed = _ImageFlipbookSpeed18;
    L.texture_st = _ImageTexture18_ST;
    L.chroma_key = _ImageChromaKey18;
    L.chroma_threshold = _ImageChromaThreshold18;
    L.chroma_feathering = _ImageChromaFeathering18;
    L.shatter.progress = _ImageShatterProgress18;
    L.shatter.shard_count = _ImageShatterShardCount18;
    L.shatter.origin = _ImageShatterOrigin18;
    L.shatter.distance = _ImageShatterDistance18.xyz;
    L.shatter.rotation = _ImageShatterRotation18;
    L.shatter.gravity = _ImageShatterGravity18;
    L.shatter.stagger = _ImageShatterStagger18;
    L.shatter.fade = _ImageShatterFade18;
    L.shatter.seed = _ImageShatterSeed18;
    return L;
}

inline float4 sample_image_texture_18(float2 uv)
{
    return _ImageTexture18.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse19) && _ImageUse19 == 0
float _ImageUse19;
int _ImageWorldSpace19;
int _ImageRootIndex19;
float4 _ImageColor19;
float4 _ImagePosition19;
float4 _ImageRotation19;
float4 _ImageScale19;
float4 _ImagePivot19;
int _ImageFlipbookCols19;
int _ImageFlipbookRows19;
int _ImageFlipbookFrame19;
float _ImageFlipbookSpeed19;
float4 _ImageTexture19_ST;
float4 _ImageChromaKey19;
float _ImageChromaThreshold19;
float _ImageChromaFeathering19;
float _ImageShatterProgress19;
float _ImageShatterShardCount19;
float4 _ImageShatterOrigin19;
float4 _ImageShatterDistance19;
float _ImageShatterRotation19;
float _ImageShatterGravity19;
float _ImageShatterStagger19;
float _ImageShatterFade19;
float _ImageShatterSeed19;
Texture2D _ImageTexture19;

inline ImageLayer load_image_layer_19()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse19;
    L.color = _ImageColor19;
    L.position = _ImagePosition19;
    L.rotation = _ImageRotation19;
    L.scale = _ImageScale19;
    L.pivot = _ImagePivot19;
    L.world_space = _ImageWorldSpace19;
    L.root_index = _ImageRootIndex19;
    L.flipbook_cols = _ImageFlipbookCols19;
    L.flipbook_rows = _ImageFlipbookRows19;
    L.flipbook_frame = _ImageFlipbookFrame19;
    L.flipbook_speed = _ImageFlipbookSpeed19;
    L.texture_st = _ImageTexture19_ST;
    L.chroma_key = _ImageChromaKey19;
    L.chroma_threshold = _ImageChromaThreshold19;
    L.chroma_feathering = _ImageChromaFeathering19;
    L.shatter.progress = _ImageShatterProgress19;
    L.shatter.shard_count = _ImageShatterShardCount19;
    L.shatter.origin = _ImageShatterOrigin19;
    L.shatter.distance = _ImageShatterDistance19.xyz;
    L.shatter.rotation = _ImageShatterRotation19;
    L.shatter.gravity = _ImageShatterGravity19;
    L.shatter.stagger = _ImageShatterStagger19;
    L.shatter.fade = _ImageShatterFade19;
    L.shatter.seed = _ImageShatterSeed19;
    return L;
}

inline float4 sample_image_texture_19(float2 uv)
{
    return _ImageTexture19.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse20) && _ImageUse20 == 0
float _ImageUse20;
int _ImageWorldSpace20;
int _ImageRootIndex20;
float4 _ImageColor20;
float4 _ImagePosition20;
float4 _ImageRotation20;
float4 _ImageScale20;
float4 _ImagePivot20;
int _ImageFlipbookCols20;
int _ImageFlipbookRows20;
int _ImageFlipbookFrame20;
float _ImageFlipbookSpeed20;
float4 _ImageTexture20_ST;
float4 _ImageChromaKey20;
float _ImageChromaThreshold20;
float _ImageChromaFeathering20;
float _ImageShatterProgress20;
float _ImageShatterShardCount20;
float4 _ImageShatterOrigin20;
float4 _ImageShatterDistance20;
float _ImageShatterRotation20;
float _ImageShatterGravity20;
float _ImageShatterStagger20;
float _ImageShatterFade20;
float _ImageShatterSeed20;
Texture2D _ImageTexture20;

inline ImageLayer load_image_layer_20()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse20;
    L.color = _ImageColor20;
    L.position = _ImagePosition20;
    L.rotation = _ImageRotation20;
    L.scale = _ImageScale20;
    L.pivot = _ImagePivot20;
    L.world_space = _ImageWorldSpace20;
    L.root_index = _ImageRootIndex20;
    L.flipbook_cols = _ImageFlipbookCols20;
    L.flipbook_rows = _ImageFlipbookRows20;
    L.flipbook_frame = _ImageFlipbookFrame20;
    L.flipbook_speed = _ImageFlipbookSpeed20;
    L.texture_st = _ImageTexture20_ST;
    L.chroma_key = _ImageChromaKey20;
    L.chroma_threshold = _ImageChromaThreshold20;
    L.chroma_feathering = _ImageChromaFeathering20;
    L.shatter.progress = _ImageShatterProgress20;
    L.shatter.shard_count = _ImageShatterShardCount20;
    L.shatter.origin = _ImageShatterOrigin20;
    L.shatter.distance = _ImageShatterDistance20.xyz;
    L.shatter.rotation = _ImageShatterRotation20;
    L.shatter.gravity = _ImageShatterGravity20;
    L.shatter.stagger = _ImageShatterStagger20;
    L.shatter.fade = _ImageShatterFade20;
    L.shatter.seed = _ImageShatterSeed20;
    return L;
}

inline float4 sample_image_texture_20(float2 uv)
{
    return _ImageTexture20.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse21) && _ImageUse21 == 0
float _ImageUse21;
int _ImageWorldSpace21;
int _ImageRootIndex21;
float4 _ImageColor21;
float4 _ImagePosition21;
float4 _ImageRotation21;
float4 _ImageScale21;
float4 _ImagePivot21;
int _ImageFlipbookCols21;
int _ImageFlipbookRows21;
int _ImageFlipbookFrame21;
float _ImageFlipbookSpeed21;
float4 _ImageTexture21_ST;
float4 _ImageChromaKey21;
float _ImageChromaThreshold21;
float _ImageChromaFeathering21;
float _ImageShatterProgress21;
float _ImageShatterShardCount21;
float4 _ImageShatterOrigin21;
float4 _ImageShatterDistance21;
float _ImageShatterRotation21;
float _ImageShatterGravity21;
float _ImageShatterStagger21;
float _ImageShatterFade21;
float _ImageShatterSeed21;
Texture2D _ImageTexture21;

inline ImageLayer load_image_layer_21()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse21;
    L.color = _ImageColor21;
    L.position = _ImagePosition21;
    L.rotation = _ImageRotation21;
    L.scale = _ImageScale21;
    L.pivot = _ImagePivot21;
    L.world_space = _ImageWorldSpace21;
    L.root_index = _ImageRootIndex21;
    L.flipbook_cols = _ImageFlipbookCols21;
    L.flipbook_rows = _ImageFlipbookRows21;
    L.flipbook_frame = _ImageFlipbookFrame21;
    L.flipbook_speed = _ImageFlipbookSpeed21;
    L.texture_st = _ImageTexture21_ST;
    L.chroma_key = _ImageChromaKey21;
    L.chroma_threshold = _ImageChromaThreshold21;
    L.chroma_feathering = _ImageChromaFeathering21;
    L.shatter.progress = _ImageShatterProgress21;
    L.shatter.shard_count = _ImageShatterShardCount21;
    L.shatter.origin = _ImageShatterOrigin21;
    L.shatter.distance = _ImageShatterDistance21.xyz;
    L.shatter.rotation = _ImageShatterRotation21;
    L.shatter.gravity = _ImageShatterGravity21;
    L.shatter.stagger = _ImageShatterStagger21;
    L.shatter.fade = _ImageShatterFade21;
    L.shatter.seed = _ImageShatterSeed21;
    return L;
}

inline float4 sample_image_texture_21(float2 uv)
{
    return _ImageTexture21.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse22) && _ImageUse22 == 0
float _ImageUse22;
int _ImageWorldSpace22;
int _ImageRootIndex22;
float4 _ImageColor22;
float4 _ImagePosition22;
float4 _ImageRotation22;
float4 _ImageScale22;
float4 _ImagePivot22;
int _ImageFlipbookCols22;
int _ImageFlipbookRows22;
int _ImageFlipbookFrame22;
float _ImageFlipbookSpeed22;
float4 _ImageTexture22_ST;
float4 _ImageChromaKey22;
float _ImageChromaThreshold22;
float _ImageChromaFeathering22;
float _ImageShatterProgress22;
float _ImageShatterShardCount22;
float4 _ImageShatterOrigin22;
float4 _ImageShatterDistance22;
float _ImageShatterRotation22;
float _ImageShatterGravity22;
float _ImageShatterStagger22;
float _ImageShatterFade22;
float _ImageShatterSeed22;
Texture2D _ImageTexture22;

inline ImageLayer load_image_layer_22()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse22;
    L.color = _ImageColor22;
    L.position = _ImagePosition22;
    L.rotation = _ImageRotation22;
    L.scale = _ImageScale22;
    L.pivot = _ImagePivot22;
    L.world_space = _ImageWorldSpace22;
    L.root_index = _ImageRootIndex22;
    L.flipbook_cols = _ImageFlipbookCols22;
    L.flipbook_rows = _ImageFlipbookRows22;
    L.flipbook_frame = _ImageFlipbookFrame22;
    L.flipbook_speed = _ImageFlipbookSpeed22;
    L.texture_st = _ImageTexture22_ST;
    L.chroma_key = _ImageChromaKey22;
    L.chroma_threshold = _ImageChromaThreshold22;
    L.chroma_feathering = _ImageChromaFeathering22;
    L.shatter.progress = _ImageShatterProgress22;
    L.shatter.shard_count = _ImageShatterShardCount22;
    L.shatter.origin = _ImageShatterOrigin22;
    L.shatter.distance = _ImageShatterDistance22.xyz;
    L.shatter.rotation = _ImageShatterRotation22;
    L.shatter.gravity = _ImageShatterGravity22;
    L.shatter.stagger = _ImageShatterStagger22;
    L.shatter.fade = _ImageShatterFade22;
    L.shatter.seed = _ImageShatterSeed22;
    return L;
}

inline float4 sample_image_texture_22(float2 uv)
{
    return _ImageTexture22.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse23) && _ImageUse23 == 0
float _ImageUse23;
int _ImageWorldSpace23;
int _ImageRootIndex23;
float4 _ImageColor23;
float4 _ImagePosition23;
float4 _ImageRotation23;
float4 _ImageScale23;
float4 _ImagePivot23;
int _ImageFlipbookCols23;
int _ImageFlipbookRows23;
int _ImageFlipbookFrame23;
float _ImageFlipbookSpeed23;
float4 _ImageTexture23_ST;
float4 _ImageChromaKey23;
float _ImageChromaThreshold23;
float _ImageChromaFeathering23;
float _ImageShatterProgress23;
float _ImageShatterShardCount23;
float4 _ImageShatterOrigin23;
float4 _ImageShatterDistance23;
float _ImageShatterRotation23;
float _ImageShatterGravity23;
float _ImageShatterStagger23;
float _ImageShatterFade23;
float _ImageShatterSeed23;
Texture2D _ImageTexture23;

inline ImageLayer load_image_layer_23()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse23;
    L.color = _ImageColor23;
    L.position = _ImagePosition23;
    L.rotation = _ImageRotation23;
    L.scale = _ImageScale23;
    L.pivot = _ImagePivot23;
    L.world_space = _ImageWorldSpace23;
    L.root_index = _ImageRootIndex23;
    L.flipbook_cols = _ImageFlipbookCols23;
    L.flipbook_rows = _ImageFlipbookRows23;
    L.flipbook_frame = _ImageFlipbookFrame23;
    L.flipbook_speed = _ImageFlipbookSpeed23;
    L.texture_st = _ImageTexture23_ST;
    L.chroma_key = _ImageChromaKey23;
    L.chroma_threshold = _ImageChromaThreshold23;
    L.chroma_feathering = _ImageChromaFeathering23;
    L.shatter.progress = _ImageShatterProgress23;
    L.shatter.shard_count = _ImageShatterShardCount23;
    L.shatter.origin = _ImageShatterOrigin23;
    L.shatter.distance = _ImageShatterDistance23.xyz;
    L.shatter.rotation = _ImageShatterRotation23;
    L.shatter.gravity = _ImageShatterGravity23;
    L.shatter.stagger = _ImageShatterStagger23;
    L.shatter.fade = _ImageShatterFade23;
    L.shatter.seed = _ImageShatterSeed23;
    return L;
}

inline float4 sample_image_texture_23(float2 uv)
{
    return _ImageTexture23.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse24) && _ImageUse24 == 0
float _ImageUse24;
int _ImageWorldSpace24;
int _ImageRootIndex24;
float4 _ImageColor24;
float4 _ImagePosition24;
float4 _ImageRotation24;
float4 _ImageScale24;
float4 _ImagePivot24;
int _ImageFlipbookCols24;
int _ImageFlipbookRows24;
int _ImageFlipbookFrame24;
float _ImageFlipbookSpeed24;
float4 _ImageTexture24_ST;
float4 _ImageChromaKey24;
float _ImageChromaThreshold24;
float _ImageChromaFeathering24;
float _ImageShatterProgress24;
float _ImageShatterShardCount24;
float4 _ImageShatterOrigin24;
float4 _ImageShatterDistance24;
float _ImageShatterRotation24;
float _ImageShatterGravity24;
float _ImageShatterStagger24;
float _ImageShatterFade24;
float _ImageShatterSeed24;
Texture2D _ImageTexture24;

inline ImageLayer load_image_layer_24()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse24;
    L.color = _ImageColor24;
    L.position = _ImagePosition24;
    L.rotation = _ImageRotation24;
    L.scale = _ImageScale24;
    L.pivot = _ImagePivot24;
    L.world_space = _ImageWorldSpace24;
    L.root_index = _ImageRootIndex24;
    L.flipbook_cols = _ImageFlipbookCols24;
    L.flipbook_rows = _ImageFlipbookRows24;
    L.flipbook_frame = _ImageFlipbookFrame24;
    L.flipbook_speed = _ImageFlipbookSpeed24;
    L.texture_st = _ImageTexture24_ST;
    L.chroma_key = _ImageChromaKey24;
    L.chroma_threshold = _ImageChromaThreshold24;
    L.chroma_feathering = _ImageChromaFeathering24;
    L.shatter.progress = _ImageShatterProgress24;
    L.shatter.shard_count = _ImageShatterShardCount24;
    L.shatter.origin = _ImageShatterOrigin24;
    L.shatter.distance = _ImageShatterDistance24.xyz;
    L.shatter.rotation = _ImageShatterRotation24;
    L.shatter.gravity = _ImageShatterGravity24;
    L.shatter.stagger = _ImageShatterStagger24;
    L.shatter.fade = _ImageShatterFade24;
    L.shatter.seed = _ImageShatterSeed24;
    return L;
}

inline float4 sample_image_texture_24(float2 uv)
{
    return _ImageTexture24.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse25) && _ImageUse25 == 0
float _ImageUse25;
int _ImageWorldSpace25;
int _ImageRootIndex25;
float4 _ImageColor25;
float4 _ImagePosition25;
float4 _ImageRotation25;
float4 _ImageScale25;
float4 _ImagePivot25;
int _ImageFlipbookCols25;
int _ImageFlipbookRows25;
int _ImageFlipbookFrame25;
float _ImageFlipbookSpeed25;
float4 _ImageTexture25_ST;
float4 _ImageChromaKey25;
float _ImageChromaThreshold25;
float _ImageChromaFeathering25;
float _ImageShatterProgress25;
float _ImageShatterShardCount25;
float4 _ImageShatterOrigin25;
float4 _ImageShatterDistance25;
float _ImageShatterRotation25;
float _ImageShatterGravity25;
float _ImageShatterStagger25;
float _ImageShatterFade25;
float _ImageShatterSeed25;
Texture2D _ImageTexture25;

inline ImageLayer load_image_layer_25()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse25;
    L.color = _ImageColor25;
    L.position = _ImagePosition25;
    L.rotation = _ImageRotation25;
    L.scale = _ImageScale25;
    L.pivot = _ImagePivot25;
    L.world_space = _ImageWorldSpace25;
    L.root_index = _ImageRootIndex25;
    L.flipbook_cols = _ImageFlipbookCols25;
    L.flipbook_rows = _ImageFlipbookRows25;
    L.flipbook_frame = _ImageFlipbookFrame25;
    L.flipbook_speed = _ImageFlipbookSpeed25;
    L.texture_st = _ImageTexture25_ST;
    L.chroma_key = _ImageChromaKey25;
    L.chroma_threshold = _ImageChromaThreshold25;
    L.chroma_feathering = _ImageChromaFeathering25;
    L.shatter.progress = _ImageShatterProgress25;
    L.shatter.shard_count = _ImageShatterShardCount25;
    L.shatter.origin = _ImageShatterOrigin25;
    L.shatter.distance = _ImageShatterDistance25.xyz;
    L.shatter.rotation = _ImageShatterRotation25;
    L.shatter.gravity = _ImageShatterGravity25;
    L.shatter.stagger = _ImageShatterStagger25;
    L.shatter.fade = _ImageShatterFade25;
    L.shatter.seed = _ImageShatterSeed25;
    return L;
}

inline float4 sample_image_texture_25(float2 uv)
{
    return _ImageTexture25.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse26) && _ImageUse26 == 0
float _ImageUse26;
int _ImageWorldSpace26;
int _ImageRootIndex26;
float4 _ImageColor26;
float4 _ImagePosition26;
float4 _ImageRotation26;
float4 _ImageScale26;
float4 _ImagePivot26;
int _ImageFlipbookCols26;
int _ImageFlipbookRows26;
int _ImageFlipbookFrame26;
float _ImageFlipbookSpeed26;
float4 _ImageTexture26_ST;
float4 _ImageChromaKey26;
float _ImageChromaThreshold26;
float _ImageChromaFeathering26;
float _ImageShatterProgress26;
float _ImageShatterShardCount26;
float4 _ImageShatterOrigin26;
float4 _ImageShatterDistance26;
float _ImageShatterRotation26;
float _ImageShatterGravity26;
float _ImageShatterStagger26;
float _ImageShatterFade26;
float _ImageShatterSeed26;
Texture2D _ImageTexture26;

inline ImageLayer load_image_layer_26()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse26;
    L.color = _ImageColor26;
    L.position = _ImagePosition26;
    L.rotation = _ImageRotation26;
    L.scale = _ImageScale26;
    L.pivot = _ImagePivot26;
    L.world_space = _ImageWorldSpace26;
    L.root_index = _ImageRootIndex26;
    L.flipbook_cols = _ImageFlipbookCols26;
    L.flipbook_rows = _ImageFlipbookRows26;
    L.flipbook_frame = _ImageFlipbookFrame26;
    L.flipbook_speed = _ImageFlipbookSpeed26;
    L.texture_st = _ImageTexture26_ST;
    L.chroma_key = _ImageChromaKey26;
    L.chroma_threshold = _ImageChromaThreshold26;
    L.chroma_feathering = _ImageChromaFeathering26;
    L.shatter.progress = _ImageShatterProgress26;
    L.shatter.shard_count = _ImageShatterShardCount26;
    L.shatter.origin = _ImageShatterOrigin26;
    L.shatter.distance = _ImageShatterDistance26.xyz;
    L.shatter.rotation = _ImageShatterRotation26;
    L.shatter.gravity = _ImageShatterGravity26;
    L.shatter.stagger = _ImageShatterStagger26;
    L.shatter.fade = _ImageShatterFade26;
    L.shatter.seed = _ImageShatterSeed26;
    return L;
}

inline float4 sample_image_texture_26(float2 uv)
{
    return _ImageTexture26.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse27) && _ImageUse27 == 0
float _ImageUse27;
int _ImageWorldSpace27;
int _ImageRootIndex27;
float4 _ImageColor27;
float4 _ImagePosition27;
float4 _ImageRotation27;
float4 _ImageScale27;
float4 _ImagePivot27;
int _ImageFlipbookCols27;
int _ImageFlipbookRows27;
int _ImageFlipbookFrame27;
float _ImageFlipbookSpeed27;
float4 _ImageTexture27_ST;
float4 _ImageChromaKey27;
float _ImageChromaThreshold27;
float _ImageChromaFeathering27;
float _ImageShatterProgress27;
float _ImageShatterShardCount27;
float4 _ImageShatterOrigin27;
float4 _ImageShatterDistance27;
float _ImageShatterRotation27;
float _ImageShatterGravity27;
float _ImageShatterStagger27;
float _ImageShatterFade27;
float _ImageShatterSeed27;
Texture2D _ImageTexture27;

inline ImageLayer load_image_layer_27()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse27;
    L.color = _ImageColor27;
    L.position = _ImagePosition27;
    L.rotation = _ImageRotation27;
    L.scale = _ImageScale27;
    L.pivot = _ImagePivot27;
    L.world_space = _ImageWorldSpace27;
    L.root_index = _ImageRootIndex27;
    L.flipbook_cols = _ImageFlipbookCols27;
    L.flipbook_rows = _ImageFlipbookRows27;
    L.flipbook_frame = _ImageFlipbookFrame27;
    L.flipbook_speed = _ImageFlipbookSpeed27;
    L.texture_st = _ImageTexture27_ST;
    L.chroma_key = _ImageChromaKey27;
    L.chroma_threshold = _ImageChromaThreshold27;
    L.chroma_feathering = _ImageChromaFeathering27;
    L.shatter.progress = _ImageShatterProgress27;
    L.shatter.shard_count = _ImageShatterShardCount27;
    L.shatter.origin = _ImageShatterOrigin27;
    L.shatter.distance = _ImageShatterDistance27.xyz;
    L.shatter.rotation = _ImageShatterRotation27;
    L.shatter.gravity = _ImageShatterGravity27;
    L.shatter.stagger = _ImageShatterStagger27;
    L.shatter.fade = _ImageShatterFade27;
    L.shatter.seed = _ImageShatterSeed27;
    return L;
}

inline float4 sample_image_texture_27(float2 uv)
{
    return _ImageTexture27.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse28) && _ImageUse28 == 0
float _ImageUse28;
int _ImageWorldSpace28;
int _ImageRootIndex28;
float4 _ImageColor28;
float4 _ImagePosition28;
float4 _ImageRotation28;
float4 _ImageScale28;
float4 _ImagePivot28;
int _ImageFlipbookCols28;
int _ImageFlipbookRows28;
int _ImageFlipbookFrame28;
float _ImageFlipbookSpeed28;
float4 _ImageTexture28_ST;
float4 _ImageChromaKey28;
float _ImageChromaThreshold28;
float _ImageChromaFeathering28;
float _ImageShatterProgress28;
float _ImageShatterShardCount28;
float4 _ImageShatterOrigin28;
float4 _ImageShatterDistance28;
float _ImageShatterRotation28;
float _ImageShatterGravity28;
float _ImageShatterStagger28;
float _ImageShatterFade28;
float _ImageShatterSeed28;
Texture2D _ImageTexture28;

inline ImageLayer load_image_layer_28()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse28;
    L.color = _ImageColor28;
    L.position = _ImagePosition28;
    L.rotation = _ImageRotation28;
    L.scale = _ImageScale28;
    L.pivot = _ImagePivot28;
    L.world_space = _ImageWorldSpace28;
    L.root_index = _ImageRootIndex28;
    L.flipbook_cols = _ImageFlipbookCols28;
    L.flipbook_rows = _ImageFlipbookRows28;
    L.flipbook_frame = _ImageFlipbookFrame28;
    L.flipbook_speed = _ImageFlipbookSpeed28;
    L.texture_st = _ImageTexture28_ST;
    L.chroma_key = _ImageChromaKey28;
    L.chroma_threshold = _ImageChromaThreshold28;
    L.chroma_feathering = _ImageChromaFeathering28;
    L.shatter.progress = _ImageShatterProgress28;
    L.shatter.shard_count = _ImageShatterShardCount28;
    L.shatter.origin = _ImageShatterOrigin28;
    L.shatter.distance = _ImageShatterDistance28.xyz;
    L.shatter.rotation = _ImageShatterRotation28;
    L.shatter.gravity = _ImageShatterGravity28;
    L.shatter.stagger = _ImageShatterStagger28;
    L.shatter.fade = _ImageShatterFade28;
    L.shatter.seed = _ImageShatterSeed28;
    return L;
}

inline float4 sample_image_texture_28(float2 uv)
{
    return _ImageTexture28.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse29) && _ImageUse29 == 0
float _ImageUse29;
int _ImageWorldSpace29;
int _ImageRootIndex29;
float4 _ImageColor29;
float4 _ImagePosition29;
float4 _ImageRotation29;
float4 _ImageScale29;
float4 _ImagePivot29;
int _ImageFlipbookCols29;
int _ImageFlipbookRows29;
int _ImageFlipbookFrame29;
float _ImageFlipbookSpeed29;
float4 _ImageTexture29_ST;
float4 _ImageChromaKey29;
float _ImageChromaThreshold29;
float _ImageChromaFeathering29;
float _ImageShatterProgress29;
float _ImageShatterShardCount29;
float4 _ImageShatterOrigin29;
float4 _ImageShatterDistance29;
float _ImageShatterRotation29;
float _ImageShatterGravity29;
float _ImageShatterStagger29;
float _ImageShatterFade29;
float _ImageShatterSeed29;
Texture2D _ImageTexture29;

inline ImageLayer load_image_layer_29()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse29;
    L.color = _ImageColor29;
    L.position = _ImagePosition29;
    L.rotation = _ImageRotation29;
    L.scale = _ImageScale29;
    L.pivot = _ImagePivot29;
    L.world_space = _ImageWorldSpace29;
    L.root_index = _ImageRootIndex29;
    L.flipbook_cols = _ImageFlipbookCols29;
    L.flipbook_rows = _ImageFlipbookRows29;
    L.flipbook_frame = _ImageFlipbookFrame29;
    L.flipbook_speed = _ImageFlipbookSpeed29;
    L.texture_st = _ImageTexture29_ST;
    L.chroma_key = _ImageChromaKey29;
    L.chroma_threshold = _ImageChromaThreshold29;
    L.chroma_feathering = _ImageChromaFeathering29;
    L.shatter.progress = _ImageShatterProgress29;
    L.shatter.shard_count = _ImageShatterShardCount29;
    L.shatter.origin = _ImageShatterOrigin29;
    L.shatter.distance = _ImageShatterDistance29.xyz;
    L.shatter.rotation = _ImageShatterRotation29;
    L.shatter.gravity = _ImageShatterGravity29;
    L.shatter.stagger = _ImageShatterStagger29;
    L.shatter.fade = _ImageShatterFade29;
    L.shatter.seed = _ImageShatterSeed29;
    return L;
}

inline float4 sample_image_texture_29(float2 uv)
{
    return _ImageTexture29.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse30) && _ImageUse30 == 0
float _ImageUse30;
int _ImageWorldSpace30;
int _ImageRootIndex30;
float4 _ImageColor30;
float4 _ImagePosition30;
float4 _ImageRotation30;
float4 _ImageScale30;
float4 _ImagePivot30;
int _ImageFlipbookCols30;
int _ImageFlipbookRows30;
int _ImageFlipbookFrame30;
float _ImageFlipbookSpeed30;
float4 _ImageTexture30_ST;
float4 _ImageChromaKey30;
float _ImageChromaThreshold30;
float _ImageChromaFeathering30;
float _ImageShatterProgress30;
float _ImageShatterShardCount30;
float4 _ImageShatterOrigin30;
float4 _ImageShatterDistance30;
float _ImageShatterRotation30;
float _ImageShatterGravity30;
float _ImageShatterStagger30;
float _ImageShatterFade30;
float _ImageShatterSeed30;
Texture2D _ImageTexture30;

inline ImageLayer load_image_layer_30()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse30;
    L.color = _ImageColor30;
    L.position = _ImagePosition30;
    L.rotation = _ImageRotation30;
    L.scale = _ImageScale30;
    L.pivot = _ImagePivot30;
    L.world_space = _ImageWorldSpace30;
    L.root_index = _ImageRootIndex30;
    L.flipbook_cols = _ImageFlipbookCols30;
    L.flipbook_rows = _ImageFlipbookRows30;
    L.flipbook_frame = _ImageFlipbookFrame30;
    L.flipbook_speed = _ImageFlipbookSpeed30;
    L.texture_st = _ImageTexture30_ST;
    L.chroma_key = _ImageChromaKey30;
    L.chroma_threshold = _ImageChromaThreshold30;
    L.chroma_feathering = _ImageChromaFeathering30;
    L.shatter.progress = _ImageShatterProgress30;
    L.shatter.shard_count = _ImageShatterShardCount30;
    L.shatter.origin = _ImageShatterOrigin30;
    L.shatter.distance = _ImageShatterDistance30.xyz;
    L.shatter.rotation = _ImageShatterRotation30;
    L.shatter.gravity = _ImageShatterGravity30;
    L.shatter.stagger = _ImageShatterStagger30;
    L.shatter.fade = _ImageShatterFade30;
    L.shatter.seed = _ImageShatterSeed30;
    return L;
}

inline float4 sample_image_texture_30(float2 uv)
{
    return _ImageTexture30.Sample(sampler_LinearRepeat, uv);
}

//endex

//ifex isNotAnimated(_ImageUse31) && _ImageUse31 == 0
float _ImageUse31;
int _ImageWorldSpace31;
int _ImageRootIndex31;
float4 _ImageColor31;
float4 _ImagePosition31;
float4 _ImageRotation31;
float4 _ImageScale31;
float4 _ImagePivot31;
int _ImageFlipbookCols31;
int _ImageFlipbookRows31;
int _ImageFlipbookFrame31;
float _ImageFlipbookSpeed31;
float4 _ImageTexture31_ST;
float4 _ImageChromaKey31;
float _ImageChromaThreshold31;
float _ImageChromaFeathering31;
float _ImageShatterProgress31;
float _ImageShatterShardCount31;
float4 _ImageShatterOrigin31;
float4 _ImageShatterDistance31;
float _ImageShatterRotation31;
float _ImageShatterGravity31;
float _ImageShatterStagger31;
float _ImageShatterFade31;
float _ImageShatterSeed31;
Texture2D _ImageTexture31;

inline ImageLayer load_image_layer_31()
{
    ImageLayer L = (ImageLayer)0;
    L.use = _ImageUse31;
    L.color = _ImageColor31;
    L.position = _ImagePosition31;
    L.rotation = _ImageRotation31;
    L.scale = _ImageScale31;
    L.pivot = _ImagePivot31;
    L.world_space = _ImageWorldSpace31;
    L.root_index = _ImageRootIndex31;
    L.flipbook_cols = _ImageFlipbookCols31;
    L.flipbook_rows = _ImageFlipbookRows31;
    L.flipbook_frame = _ImageFlipbookFrame31;
    L.flipbook_speed = _ImageFlipbookSpeed31;
    L.texture_st = _ImageTexture31_ST;
    L.chroma_key = _ImageChromaKey31;
    L.chroma_threshold = _ImageChromaThreshold31;
    L.chroma_feathering = _ImageChromaFeathering31;
    L.shatter.progress = _ImageShatterProgress31;
    L.shatter.shard_count = _ImageShatterShardCount31;
    L.shatter.origin = _ImageShatterOrigin31;
    L.shatter.distance = _ImageShatterDistance31.xyz;
    L.shatter.rotation = _ImageShatterRotation31;
    L.shatter.gravity = _ImageShatterGravity31;
    L.shatter.stagger = _ImageShatterStagger31;
    L.shatter.fade = _ImageShatterFade31;
    L.shatter.seed = _ImageShatterSeed31;
    return L;
}

inline float4 sample_image_texture_31(float2 uv)
{
    return _ImageTexture31.Sample(sampler_LinearRepeat, uv);
}

//endex

// <<< AUTOGEN_IMAGE_BINDINGS_END >>>

#endif // TYPOGRAPHY_IMAGE_LAYER_BINDINGS_INCLUDED

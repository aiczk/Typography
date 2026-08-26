#ifndef TYPOGRAPHY_LAYER_MACROS_INCLUDED
#define TYPOGRAPHY_LAYER_MACROS_INCLUDED

#define DISPATCH_LAYER_CASE(N) case N: layer = load_text_layer_##N(); break;

#define DISPATCH_IMAGE_LAYER_CASE(N) case N: L = load_image_layer_##N(); break;
#define DISPATCH_IMAGE_TEXTURE_CASE(N, uv) case N: image_color = sample_image_texture_##N(uv); break;

#endif

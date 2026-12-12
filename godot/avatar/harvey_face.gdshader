// Harvey, soft shading (default look): Godot's wrapped-Lambert lighting.
shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_back, diffuse_lambert_wrap, specular_schlick_ggx;
#include "res://avatar/harvey_common.gdshaderinc"

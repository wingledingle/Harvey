// Harvey, cel / toon shading: same features and API, lighting snapped into flat bands.
// cel_soft ~0.015 = hard cel; ~0.1 = soft-cel (used by the "hybrid" style).
shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_back, specular_disabled;
#define CEL
#include "res://avatar/harvey_common.gdshaderinc"

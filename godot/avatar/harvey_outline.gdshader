// Ink outline for the cel styles: inverted hull (back faces of a slightly inflated copy).
// Used as next_pass of the Harvey material, so it follows the same skinned mesh. One extra draw call.
shader_type spatial;
render_mode unshaded, cull_front, depth_draw_opaque, blend_mix;

uniform vec3 line_color : source_color = vec3(0.23, 0.13, 0.10);
uniform float width = 0.009;          // model units (Harvey is ~2 units tall)
uniform float screen_scale = 0.35;    // grows the width with distance so lines stay similar on screen

void vertex() {
	vec4 vp = MODELVIEW_MATRIX * vec4(VERTEX, 1.0);
	float grow = width * mix(1.0, -vp.z / 4.0, screen_scale);
	VERTEX += NORMAL * grow;
}

void fragment() {
	ALBEDO = line_color;
}

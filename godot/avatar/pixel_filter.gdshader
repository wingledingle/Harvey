// Pixel-art post filter (canvas_item, Compatibility-safe).
shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_nearest;
uniform float pixel_size = 6.0;   // screen pixels per art pixel
uniform float levels = 7.0;       // colour steps per channel
uniform float dither = 0.75;      // 0 = flat posterize, 1 = full ordered dither

float bayer4(vec2 p) {
	int x = int(mod(p.x, 4.0)), y = int(mod(p.y, 4.0));
	int i = x + y * 4;
	// 4x4 Bayer matrix, row major
	float m[16] = float[16](0.0, 8.0, 2.0, 10.0, 12.0, 4.0, 14.0, 6.0, 3.0, 11.0, 1.0, 9.0, 15.0, 7.0, 13.0, 5.0);
	return (m[i] + 0.5) / 16.0;
}

void fragment() {
	vec2 cell = pixel_size * SCREEN_PIXEL_SIZE;
	vec2 g = floor(SCREEN_UV / cell);
	vec3 c = textureLod(screen_tex, (g + 0.5) * cell, 0.0).rgb;
	float n = levels - 1.0;
	c = floor(c * n + 0.5 + (bayer4(g) - 0.5) * dither) / n;
	COLOR = vec4(clamp(c, 0.0, 1.0), 1.0);
}

shader_type canvas_item;

uniform float blur_radius : hint_range(0.0, 20.0) = 6.0;
uniform float dark_amount : hint_range(0.0, 1.0) = 0.25;
uniform sampler2D screen_tex : hint_screen_texture, filter_linear;

void fragment() {
	vec2 step_px = SCREEN_PIXEL_SIZE * blur_radius;
	vec3 acc = vec3(0.0);
	float n = 0.0;
	for (int x = -4; x <= 4; x++) {
		for (int y = -4; y <= 4; y++) {
			vec2 o = vec2(float(x), float(y)) / 4.0 * step_px;
			acc += texture(screen_tex, SCREEN_UV + o).rgb;
			n += 1.0;
		}
	}
	vec3 col = acc / n;
	COLOR = vec4(col * (1.0 - dark_amount), 1.0);
}
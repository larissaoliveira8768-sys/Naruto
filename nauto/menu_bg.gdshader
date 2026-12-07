shader_type canvas_item;

// Cores do céu (pôr do sol de Konoha)
uniform vec4 sky_top : source_color = vec4(1.0, 0.55, 0.2, 1.0);
uniform vec4 sky_mid : source_color = vec4(0.95, 0.25, 0.25, 1.0);
uniform vec4 sky_bottom : source_color = vec4(0.12, 0.1, 0.3, 1.0);
uniform vec4 chakra_color : source_color = vec4(0.35, 0.8, 1.0, 1.0);
uniform vec4 silhouette_color : source_color = vec4(0.05, 0.05, 0.1, 1.0);

uniform float anim_speed = 1.0;
// Quantos níveis de cor por canal (cel-shade). 4 = visual mais "chapado"
uniform int color_bands = 4;
uniform float streak_strength = 0.35;
uniform float halftone_strength = 0.12;
// Intensidade do redemoinho de chakra
uniform float chakra_strength = 0.7;

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

void fragment() {
	vec2 uv = UV;
	float t = TIME * anim_speed;

	// 1) Gradiente do céu
	vec3 sky = mix(sky_top.rgb, sky_mid.rgb, smoothstep(0.0, 0.5, uv.y));
	sky = mix(sky, sky_bottom.rgb, smoothstep(0.45, 1.0, uv.y));

	// 2) Cel-shade: quantiza as cores em faixas
	float bands = float(color_bands);
	sky = floor(sky * bands + 0.5) / bands;

	// 3) Redemoinho de chakra em espiral, pulsando no centro
	vec2 center = vec2(0.5, 0.42);
	vec2 d = uv - center;
	d.x *= 1.6;
	float r = length(d);
	float a = atan(d.y, d.x);
	float spiral = sin(a * 3.0 - r * 22.0 + t * 4.0);
	float swirl_mask = smoothstep(0.75, 1.0, spiral) * exp(-r * 4.0);
	swirl_mask *= 0.8 + 0.2 * sin(t * 3.0);
	sky = mix(sky, chakra_color.rgb, swirl_mask * chakra_strength);

	// 4) Linhas de velocidade diagonais (speed lines)
	float s = uv.x * 1.4 + uv.y * 2.2 - t * 0.9;
	float row = floor(s * 14.0);
	float f = fract(s * 14.0);
	float streak_on = step(0.9, hash(vec2(row, 7.0)));
	float band = step(0.42, f) - step(0.5, f);
	sky = mix(sky, vec3(1.0), streak_on * band * streak_strength);

	// 5) Textura de halftone (pontinhos) que escurece para baixo
	vec2 grid = fract(uv * vec2(160.0, 90.0)) - 0.5;
	float dot_r = length(grid);
	float dots = step(dot_r, 0.18 + 0.08 * sin(t * 2.0 + uv.x * 6.0));
	sky *= 1.0 - dots * halftone_strength * uv.y;

	// 6) Silhueta de colinas/vila no horizonte
	float hill = 0.78 + 0.03 * sin(uv.x * 5.0 + t * 0.3) + 0.015 * sin(uv.x * 19.0 - t * 0.5);
	// Torre simples de vila no meio
	float tower_x = step(abs(uv.x - 0.62), 0.018);
	float tower = tower_x * step(0.66, uv.y);
	float ground = max(step(hill, uv.y), tower);
	sky = mix(sky, silhouette_color.rgb, ground);

	COLOR = vec4(sky, 1.0);
}

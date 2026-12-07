shader_type canvas_item;

// Posição X (em pixels de tela) da faixa de brilho. Controlada pelo script.
uniform float sweep_x = -1000.0;
uniform float band_width = 45.0;
uniform vec4 shine_color : source_color = vec4(1.0, 0.97, 0.7, 1.0);
uniform float shine_strength = 0.85;

void fragment() {
	vec4 c = COLOR;
	float band = 1.0 - smoothstep(0.0, band_width, abs(FRAGCOORD.x - sweep_x));
	c.rgb = mix(c.rgb, shine_color.rgb, band * shine_strength * c.a);
	COLOR = c;
}

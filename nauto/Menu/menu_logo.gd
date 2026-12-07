extends Control

# Fonte grossa e condensada é o ideal (arraste um .ttf/.otf aqui no Inspector).
# Se ficar vazio, usa a fonte padrão do Godot.
@export var font: Font
@export var top_text: String = "NARUTO:"
@export var main_text: String = "CAMPUS DA FOLHA"
@export var top_size: int = 52
@export var main_size: int = 112
@export var skew: float = -0.22          # inclinação do itálico (negativo = inclina para a direita)
@export var shine_period: float = 3.0    # segundos entre cada brilho
@export var intro_delay: float = 0.2

# Cores estilo Ninja Storm
const COL_FILL := Color(1.0, 0.72, 0.1)
const COL_SHADOW := Color(0.75, 0.25, 0.05)
const COL_OUTLINE := Color(0.05, 0.03, 0.02)
const COL_TOP := Color(1.0, 1.0, 1.0)
const COL_SLASH := Color(0.12, 0.08, 0.08, 0.92)
const COL_SLASH_EDGE := Color(1.0, 0.45, 0.1)

var _reveal := 0.0   # 0 a 1: escala/fade do texto
var _slash := 0.0    # 0 a 1: quanto do slash diagonal já apareceu
var _time := 0.0


func _ready() -> void:
	custom_minimum_size = Vector2(900, 320)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	if font == null:
		font = ThemeDB.fallback_font

	var mat := ShaderMaterial.new()
	mat.shader = preload("res://logo_shine.gdshader")
	material = mat

	_play_intro()


func _play_intro() -> void:
	var tw := create_tween()
	tw.tween_interval(intro_delay)
	tw.tween_property(self, "_slash", 1.0, 0.35).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tw.tween_property(self, "_reveal", 1.0, 0.45).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _process(delta: float) -> void:
	_time += delta
	# Brilho passando da esquerda para a direita a cada shine_period segundos
	var progress := fmod(_time, shine_period) / shine_period
	var sweep_px := global_position.x + (-0.2 + 1.4 * progress) * size.x
	(material as ShaderMaterial).set_shader_parameter("sweep_x", sweep_px)
	queue_redraw()


func _draw() -> void:
	if font == null or _reveal <= 0.0:
		return

	var center := size * 0.5
	var k := maxf(_reveal, 0.001)

	# --- Slash diagonal atrás do título ---
	draw_set_transform_matrix(Transform2D.IDENTITY)
	_draw_slash(center)

	# --- Transformação do texto: escala de entrada + itálico ---
	draw_set_transform_matrix(Transform2D(Vector2(k, 0.0), Vector2(skew * k, k), center))
	_draw_text_block()

	draw_set_transform_matrix(Transform2D.IDENTITY)


func _draw_slash(center: Vector2) -> void:
	var half_w := size.x * 0.56
	var half_h := size.y * 0.42
	var p_start := Vector2(-half_w, half_h * 0.35)
	var p_end := Vector2(half_w, -half_h * 0.35)
	var thick := 42.0
	var perp := Vector2(0.0, thick).rotated((p_end - p_start).angle()) * 0.5

	# Parte visível cresce até _slash
	var tip := p_start.lerp(p_end, _slash)
	var pts := PackedVector2Array([
		center + p_start - perp,
		center + tip - perp,
		center + tip + perp,
		center + p_start + perp,
	])
	draw_colored_polygon(pts, COL_SLASH)

	# Borda laranja fina na parte de cima do slash
	var edge_a := center + p_start - perp * 1.3
	var edge_b := center + tip - perp * 1.3
	draw_line(edge_a, edge_b, COL_SLASH_EDGE, 5.0)


func _draw_text_block() -> void:
	# Linha de cima: "NARUTO:" em branco com contorno preto
	var top_w := font.get_string_size(top_text, HORIZONTAL_ALIGNMENT_LEFT, -1, top_size).x
	var top_pos := Vector2(-top_w * 0.5, -70.0)
	_draw_outlined(top_text, top_pos, top_size, COL_TOP, 10)

	# Linha principal: "CAMPUS DA FOLHA" em laranja/amarelo, sombra e contorno
	var main_w := font.get_string_size(main_text, HORIZONTAL_ALIGNMENT_LEFT, -1, main_size).x
	var main_pos := Vector2(-main_w * 0.5, 80.0)

	# Sombra deslocada (dá a profundidade típica dos títulos)
	draw_string(font, main_pos + Vector2(8, 8), main_text, HORIZONTAL_ALIGNMENT_LEFT, -1, main_size, COL_SHADOW)
	_draw_outlined(main_text, main_pos, main_size, COL_FILL, 16)


func _draw_outlined(txt: String, pos: Vector2, font_size: int, fill: Color, outline: int) -> void:
	draw_string_outline(font, pos, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, outline, COL_OUTLINE)
	draw_string(font, pos, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, fill)

extends Control

@export var max_value: int = 2000
@export var bar_color: Color = Color(0.95, 0.75, 0.3)
@export var bg_color: Color = Color(0.1, 0.08, 0.06, 0.85)
@export var anim_time: float = 0.3
@export var font: Font

var barra: ProgressBar
var numero: Label


func _ready() -> void:
	add_to_group("hud_score")
	custom_minimum_size = Vector2(400, 80)
	mouse_filter = Control.MOUSE_FILTER_IGNORE

	barra = ProgressBar.new()
	barra.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	barra.min_value = 0
	barra.max_value = max_value
	barra.value = 0
	barra.show_percentage = false
	barra.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var fill := StyleBoxFlat.new()
	fill.bg_color = bar_color
	fill.set_corner_radius_all(6)
	barra.add_theme_stylebox_override("fill", fill)

	var fundo := StyleBoxFlat.new()
	fundo.bg_color = bg_color
	fundo.set_corner_radius_all(6)
	barra.add_theme_stylebox_override("background", fundo)
	add_child(barra)

	numero = Label.new()
	numero.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	numero.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	numero.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	numero.mouse_filter = Control.MOUSE_FILTER_IGNORE
	numero.text = "0"
	if font != null:
		numero.add_theme_font_override("font", font)
	numero.add_theme_font_size_override("font_size", 48)
	numero.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0))
	numero.add_theme_color_override("font_outline_color", Color(0.05, 0.03, 0.02))
	numero.add_theme_constant_override("outline_size", 8)
	add_child(numero)


func set_score(valor: int) -> void:
	var alvo: float = float(mini(valor, max_value))
	var tw: Tween = create_tween()
	tw.tween_property(barra, "value", alvo, anim_time).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	numero.text = str(valor)

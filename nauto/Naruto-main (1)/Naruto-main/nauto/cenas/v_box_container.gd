extends VBoxContainer

@export var button_font: Font
@export var base_size: int = 56
@export var grow_amount: int = 20
@export var anim_time: float = 0.15
@export var text_color: Color = Color(1.0, 1.0, 1.0)
@export var glow_color: Color = Color(0.4, 0.9, 1.0, 1.0)
@export var glow_spread: int = 14


func _ready() -> void:
	alignment = ALIGNMENT_CENTER
	add_theme_constant_override("separation", 10)

	var first: Button = null
	for child in get_children():
		if child is Button:
			_setup_button(child)
			if first == null:
				first = child

	if first:
		first.call_deferred("grab_focus")


func _setup_button(b: Button) -> void:
	b.flat = true
	b.alignment = HORIZONTAL_ALIGNMENT_RIGHT
	b.focus_mode = Control.FOCUS_ALL
	b.custom_minimum_size = Vector2(420, 80)
	b.clip_contents = false

	var empty := StyleBoxEmpty.new()
	for state in ["normal", "hover", "pressed", "focus"]:
		b.add_theme_stylebox_override(state, empty)

	if button_font != null:
		b.add_theme_font_override("font", button_font)

	b.add_theme_color_override("font_color", text_color)
	b.add_theme_color_override("font_hover_color", text_color)
	b.add_theme_color_override("font_focus_color", text_color)
	b.add_theme_color_override("font_pressed_color", text_color)
	b.add_theme_color_override("font_outline_color", Color(0.02, 0.02, 0.05))
	b.add_theme_constant_override("outline_size", 10)

	# Camada de brilho: um Label por trás do botão, com o mesmo texto
	var glow := Label.new()
	glow.name = "Glow"
	glow.text = b.text
	glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	glow.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	glow.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	glow.modulate = Color(glow_color.r, glow_color.g, glow_color.b, 0.0)
	glow.add_theme_color_override("font_color", glow_color)
	glow.add_theme_color_override("font_outline_color", glow_color)
	glow.add_theme_constant_override("outline_size", glow_spread)
	if button_font != null:
		glow.add_theme_font_override("font", button_font)
	b.add_child(glow)
	b.move_child(glow, 0)
	glow.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	b.set_meta("glow", glow)
	b.set_meta("p", 0.0)
	_apply(0.0, b)

	b.mouse_entered.connect(b.grab_focus)
	b.focus_entered.connect(_animate.bind(b, 1.0))
	b.focus_exited.connect(_animate.bind(b, 0.0))


func _animate(b: Button, target: float) -> void:
	var tw := create_tween()
	tw.tween_method(_apply.bind(b), float(b.get_meta("p")), target, anim_time).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)


func _apply(p: float, b: Button) -> void:
	b.set_meta("p", p)
	b.add_theme_font_size_override("font_size", int(round(base_size + grow_amount * p)))

	var glow: Label = b.get_meta("glow")
	glow.add_theme_font_size_override("font_size", int(round(base_size + grow_amount * p)))
	glow.modulate.a = p * 0.85

extends VBoxContainer

@export var button_font: Font
@export var base_size: int = 56
@export var grow_amount: int = 20
@export var anim_time: float = 0.15
@export var text_color: Color = Color(1.0, 1.0, 1.0)
@export var outline_color: Color = Color(0.02, 0.02, 0.05)
@export var glow_color: Color = Color(0.4, 0.9, 1.0, 1.0)
@export var glow_spread: int = 14


func _ready() -> void:
	alignment = ALIGNMENT_CENTER
	size_flags_horizontal = Control.SIZE_SHRINK_CENTER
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
	var label_text: String = b.text
	b.text = ""
	b.flat = true
	b.focus_mode = Control.FOCUS_ALL
	b.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	b.custom_minimum_size = Vector2(420, 80)

	var empty := StyleBoxEmpty.new()
	for state in ["normal", "hover", "pressed", "focus", "disabled"]:
		b.add_theme_stylebox_override(state, empty)

	# Camada de brilho (atrás): preenchimento e contorno na cor do brilho
	var glow: Label = _make_label(label_text, glow_color, glow_color, glow_spread)
	glow.name = "Glow"
	glow.modulate.a = 0.0
	b.add_child(glow)

	# Texto (na frente): branco com contorno preto
	var front: Label = _make_label(label_text, text_color, outline_color, 10)
	front.name = "Texto"
	b.add_child(front)

	b.set_meta("glow", glow)
	b.set_meta("front", front)
	b.set_meta("p", 0.0)
	_apply(0.0, b)

	b.mouse_entered.connect(b.grab_focus)
	b.focus_entered.connect(_animate.bind(b, 1.0))
	b.focus_exited.connect(_animate.bind(b, 0.0))


func _make_label(txt: String, fill: Color, outline: Color, outline_px: int) -> Label:
	var l := Label.new()
	l.text = txt
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	if button_font != null:
		l.add_theme_font_override("font", button_font)
	l.add_theme_color_override("font_color", fill)
	l.add_theme_color_override("font_outline_color", outline)
	l.add_theme_constant_override("outline_size", outline_px)
	return l


func _animate(b: Button, target: float) -> void:
	var tw: Tween = create_tween()
	tw.tween_method(_apply.bind(b), float(b.get_meta("p")), target, anim_time) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)


func _apply(p: float, b: Button) -> void:
	b.set_meta("p", p)
	var size_px: int = int(round(base_size + grow_amount * p))

	var glow: Label = b.get_meta("glow")
	var front: Label = b.get_meta("front")
	glow.add_theme_font_size_override("font_size", size_px)
	front.add_theme_font_size_override("font_size", size_px)
	glow.modulate.a = p * 0.9

extends ColorRect

# Opcional: arraste uma textura de folha (PNG pequeno) aqui no Inspector
@export var leaf_texture: Texture2D
@export var leaf_amount: int = 40

var _leaves: CPUParticles2D


func _ready() -> void:
	# Ocupa a tela toda e não bloqueia cliques dos botões
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	color = Color.WHITE

	var mat := ShaderMaterial.new()
	mat.shader = preload("res://menu_bg.gdshader")
	material = mat

	# O tamanho só é definido depois do layout, então criamos as folhas no próximo frame
	call_deferred("_setup_leaves")


func _setup_leaves() -> void:
	if _leaves:
		_leaves.queue_free()

	_leaves = CPUParticles2D.new()
	_leaves.amount = leaf_amount
	_leaves.lifetime = 10.0
	_leaves.preprocess = 10.0  # já começa com a tela cheia de folhas
	_leaves.texture = leaf_texture

	_leaves.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	_leaves.emission_rect_extents = Vector2(size.x * 0.5, 10.0)
	_leaves.position = Vector2(size.x * 0.5, -20.0)

	_leaves.direction = Vector2(-0.4, 1.0)
	_leaves.spread = 25.0
	_leaves.initial_velocity_min = 40.0
	_leaves.initial_velocity_max = 90.0
	_leaves.gravity = Vector2.ZERO
	_leaves.angular_velocity_min = -180.0
	_leaves.angular_velocity_max = 180.0
	_leaves.scale_amount_min = 4.0
	_leaves.scale_amount_max = 8.0
	_leaves.color = Color(0.95, 0.6, 0.2)

	add_child(_leaves)

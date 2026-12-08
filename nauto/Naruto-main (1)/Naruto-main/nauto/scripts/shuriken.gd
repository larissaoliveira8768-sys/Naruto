extends Area2D

const SPEED := 350.0

var direction := Vector2.RIGHT

func _ready() -> void:
	var alvo := get_tree().get_first_node_in_group("player")
	if alvo:
		direction = (alvo.global_position - global_position).normalized()

	$AnimatedSprite2D.play("girar")

	# Some sozinha depois de 6 segundos se errar
	get_tree().create_timer(6.0).timeout.connect(queue_free)

func _physics_process(delta: float) -> void:
	global_position += direction * SPEED * delta

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if body.has_method("go_to_dead_state") and body.status != body.PlayerState.dead:
			body.go_to_dead_state()
		queue_free()

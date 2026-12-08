extends CharacterBody2D

@export var velocidade := 150.0
@export var direcao := -1  # -1 esquerda, 1 direita
const RAIO := 30.0

func _ready() -> void:
	var fps: float = velocidade / (TAU * RAIO) * 12.0
	var escala: float = fps / $AnimatedSprite2D.sprite_frames.get_animation_speed("rolar")
	if direcao < 0:
		$AnimatedSprite2D.play("rolar", escala)
	else:
		$AnimatedSprite2D.play("rolar", -escala, true)
	get_tree().create_timer(20.0).timeout.connect(queue_free)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	velocity.x = direcao * velocidade
	move_and_slide()


func _on_area_dano_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if body.has_method("go_to_dead_state") and body.status != body.PlayerState.dead:
			body.go_to_dead_state()

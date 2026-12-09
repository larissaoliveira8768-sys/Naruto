extends CharacterBody2D

enum PlayerState {
	idle,
	walk,
	jump,
	dead
}
var chakra: int = 0
@onready var animated: AnimatedSprite2D = $AnimatedSprite2D
@onready var reload_timer: Timer = $ReloadTimer

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var status: PlayerState

func _ready() -> void:
	go_to_idle_state()
		


func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity += get_gravity() * delta

	match status:
		PlayerState.idle:
			idle_state()
		PlayerState.walk:
			walk_state()
		PlayerState.jump:
			jump_state()
		PlayerState.dead:
			dead_state()


	move_and_slide()

func go_to_idle_state():
	status = PlayerState.idle
	animated.play("idle")

func go_to_walk_state():
	status = PlayerState.walk
	animated.play("walk")

func go_to_jump_state():
	status = PlayerState.jump
	animated.play("jump")
	velocity.y = JUMP_VELOCITY

func go_to_dead_state():
	status = PlayerState.dead
	animated.play("dead")
	velocity = Vector2.ZERO
	reload_timer.start()


func idle_state():
	move()
	if velocity.x != 0:
		go_to_walk_state()
		return
	if Input.is_action_just_pressed("jump"):
		go_to_jump_state()
		return

func walk_state():
	move()
	if velocity.x == 0:
		go_to_idle_state()
		return
	if Input.is_action_just_pressed("jump"):
		go_to_jump_state()
		return

func jump_state():
	move()
	if is_on_floor():
		if velocity.x == 0:
			go_to_idle_state()
		else:
			go_to_walk_state()
		return

func dead_state():
	pass


func move():
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if direction < 0:
		animated.flip_h = true
	
	if direction > 0:
		animated.flip_h = false


func _on_hitbox_area_entered(area: Area2D) -> void:
	var alvo: Node = area.get_parent()
	if not alvo.has_method("take_damage"):
		return

	if velocity.y > 0:
		alvo.take_damage()
	else:
		if status != PlayerState.dead:
			go_to_dead_state()

func _on_reload_timer_timeout() -> void:
	Globals.morrer()

signal chakra_atualizado(valor)

func adicionar_chakra(quantidade: int):
	chakra += quantidade
	chakra_atualizado.emit(chakra)

func chakra_pequeno():
	adicionar_chakra(20)

func chakra_medio():
	adicionar_chakra(30)

func chakra_grande():
	adicionar_chakra(50)

func chakra_click():
	adicionar_chakra(10)

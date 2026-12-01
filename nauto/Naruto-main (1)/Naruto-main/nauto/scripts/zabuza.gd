extends CharacterBody2D
@onready var animated: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitbox: Area2D = $hitbox
@onready var wall_detector: RayCast2D = $WallDetector
@onready var ground_detector: RayCast2D = $GroundDetector

enum ZabuzaState {
	walk,
	dead
}

const SPEED = 100.0
const JUMP_VELOCITY = -400.0

var status = ZabuzaState
var direction = 1

func _ready() -> void:
	go_to_walk_state()

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	match status:
		ZabuzaState.walk:
			walk_state()
		ZabuzaState.dead:
			dead_state()

	move_and_slide()

func go_to_walk_state():
	status = ZabuzaState.walk
	animated.play("walk")

func go_to_dead_state():
	status = ZabuzaState.dead
	animated.play("dead")
	hitbox.process_mode = Node.PROCESS_MODE_DISABLED
	velocity = Vector2.ZERO

func walk_state():
	velocity.x = SPEED * direction
	
	if wall_detector.is_colliding():
		scale.x *= -1
		direction *= -1
	if not ground_detector.is_colliding():
		scale.x *= -1
		direction *= -1

func dead_state():
	pass

func take_damage():
	go_to_dead_state()

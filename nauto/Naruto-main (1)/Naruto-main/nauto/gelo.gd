extends Node2D

const WAIT_DURATION := 1.0

@onready var platform: AnimatableBody2D = $platform

@export var move_speed := 3.0
@export var distance := 192
@export var move_horizontal := true

var follow := Vector2.ZERO
var platform_center := 16


func _ready() -> void:
	if platform == null:
		push_error("Nó 'platform' não encontrado.")
		return
	move_platform()


func _physics_process(delta: float) -> void:
	if platform == null:
		return
	var weight := 1.0 - exp(-20.0 * delta)
	platform.position = platform.position.lerp(follow, weight)


func move_platform() -> void:
	var move_direction := Vector2.RIGHT * distance if move_horizontal else Vector2.UP * distance
	var speed_px_per_sec := float(move_speed * platform_center)
	if speed_px_per_sec <= 0.0:
		return

	var duration := move_direction.length() / speed_px_per_sec

	var platform_tween := create_tween()
	platform_tween.set_loops()
	platform_tween.set_trans(Tween.TRANS_LINEAR)
	platform_tween.set_ease(Tween.EASE_IN_OUT)

	platform_tween.tween_property(self, "follow", move_direction, duration).set_delay(WAIT_DURATION)
	platform_tween.tween_property(self, "follow", Vector2.ZERO, duration).set_delay(duration + WAIT_DURATION * 2.0)

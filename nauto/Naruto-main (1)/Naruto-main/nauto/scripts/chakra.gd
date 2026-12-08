extends Area2D

@export var chakra: int = 100


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body):
	if body.is_in_group("player"):
		body.adicionar_chakra(chakra)
		GameManager.add_stats(chakra)

		set_deferred("monitoring", false)
		queue_free()


extends Area2D

func _ready():
	monitoring = true
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	print("Algo entrou na zona: ", body.name)

	if body.is_in_group("player"):
		print("NARUTO MORREU!")
		get_tree().call_deferred("reload_current_scene")

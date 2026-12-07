
extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Globals.chakra = 0
		Globals.score = 0
		get_tree().call_deferred("reload_current_scene")

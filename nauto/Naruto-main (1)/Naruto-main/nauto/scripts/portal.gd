extends Area2D

@export_file("*.tscn") var proxima_fase: String

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		if proxima_fase != "":
			get_tree().call_deferred("change_scene_to_file", proxima_fase)
		else:
			print("Erro: Nenhuma cena configurada no portal!")

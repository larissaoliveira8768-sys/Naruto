extends Area2D

# Caminho para a próxima cena (substitua pelo caminho correto do seu arquivo .tscn)
@export_file("res://cenas/fase_2.tscn") var proxima_fase: String

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		if proxima_fase:
			# Carrega a nova fase de forma segura
			get_tree().call_deferred("res://cenas/fase_2.tscn")
		else:
			print("Erro: Nenhuma cena configurada no portão!")

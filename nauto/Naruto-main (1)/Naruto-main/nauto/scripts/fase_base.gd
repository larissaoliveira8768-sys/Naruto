extends Node2D

func _ready() -> void:
	var caminho := "res://cenas/naruto.tscn"
	if Game.personagem_escolhido == "sakura":
		caminho = "res://cenas/sakura.tscn"

	var jogador = load(caminho).instantiate()
	jogador.global_position = $SpawnPoint.global_position
	add_child(jogador)

extends Node2D

@export var limite_esquerda := 0
@export var limite_direita := 3000
@export var limite_cima := 0
@export var limite_baixo := 648
@export var shuriken_scene: PackedScene
@export var tronco_scene: PackedScene
@export var tronco_direcao := -1  # -1 esquerda, 1 direita


func _ready() -> void:
	var caminho := "res://cenas/naruto.tscn"
	if Game.personagem_escolhido == "sakura":
		caminho = "res://cenas/sakura.tscn"

	var jogador = load(caminho).instantiate()
	jogador.global_position = $SpawnPoint.global_position
	add_child(jogador)

	var cam := jogador.get_node_or_null("Camera2D") as Camera2D
	if cam:
		cam.limit_left = limite_esquerda
		cam.limit_right = limite_direita
		cam.limit_top = limite_cima
		cam.limit_bottom = limite_baixo
	else:
		push_warning("Camera2D não encontrada no jogador!")


func _on_shuriken_timer_timeout() -> void:
	if shuriken_scene == null:
		return

	for ponto in $SpawnShuriken.get_children():
		var s = shuriken_scene.instantiate()
		s.global_position = ponto.global_position
		add_child(s)


func _on_tronco_timer_timeout() -> void:
	print("timer disparou")
	var spawn := get_node_or_null("SpawnTronco") as Marker2D
	print("spawn: ", spawn, " | cena: ", tronco_scene)
	if tronco_scene == null or spawn == null:
		return

	var t = tronco_scene.instantiate()
	t.direcao = tronco_direcao
	t.global_position = spawn.global_position
	add_child(t)
	print("tronco criado em: ", t.global_position)

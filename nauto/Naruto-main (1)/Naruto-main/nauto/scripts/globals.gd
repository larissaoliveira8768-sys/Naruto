
extends Node

var chakra: int = 0
var score: int = 0

var fase_atual := "res://cenas/fase_1.tscn"

var morrendo := false

func morrer() -> void:
	if morrendo:
		return
	morrendo = true

	chakra = 0
	score = 0
	GameManager.reset_stats()

	var cena := get_tree().current_scene
	if cena != null:
		fase_atual = cena.scene_file_path

	get_tree().change_scene_to_file("res://morte.tscn")

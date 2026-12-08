
extends Node

var chakra: int = 0
var score: int = 0

var fase_atual := "res://cenas/fase_1.tscn"

func morrer() -> void:
	chakra = 0
	score = 0
	fase_atual = get_tree().current_scene.scene_file_path
	get_tree().change_scene_to_file("res://cenas/morte.tscn")

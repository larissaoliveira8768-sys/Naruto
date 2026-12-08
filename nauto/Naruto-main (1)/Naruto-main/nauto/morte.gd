
extends Control

func _ready():
	$VBoxContainer/Cena1.pressed.connect(_on_cena1_pressed)
	$VBoxContainer/reiniciar.pressed.connect(_on_reiniciar_pressed)
	$VBoxContainer/Sair.pressed.connect(_on_sair_pressed)

func _on_cena1_pressed():
	get_tree().change_scene_to_file("res://cenas/fase_1.tscn")

func _on_reiniciar_pressed():
	get_tree().reload_current_scene()

func _on_sair_pressed():
	get_tree().quit()

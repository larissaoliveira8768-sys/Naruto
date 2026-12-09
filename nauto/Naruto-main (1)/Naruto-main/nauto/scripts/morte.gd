extends Control

func _ready() -> void:
	Globals.morrendo = false

	$VBoxContainer/inicio.pressed.connect(_on_inicio_pressed)
	$VBoxContainer/reiniciar.pressed.connect(_on_reiniciar_pressed)
	$VBoxContainer/SAIR.pressed.connect(_on_sair_pressed)

func _on_inicio_pressed() -> void:
	get_tree().change_scene_to_file("res://cenas/menu.tscn")

func _on_reiniciar_pressed() -> void:
	get_tree().change_scene_to_file(Globals.fase_atual)

func _on_sair_pressed() -> void:
	get_tree().quit()

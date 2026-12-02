extends Area2D

var transicao_iniciada = false

func _ready():
	body_entered.connect(_on_body_entered)
	print("PORTAL PRONTO")


func _on_body_entered(body):
	print("Objeto detectado: ", body.name)

	# Ignorar plataformas e outros objetos
	if not body.is_in_group("player"):
		return

	if transicao_iniciada:
		return

	transicao_iniciada = true
	print("NARUTO OU SAKURA DETECTADO!")

	var erro = get_tree().change_scene_to_file(
		"res://cenas/fase_2.tscn"
	)

	if erro != OK:
		print("ERRO AO CARREGAR A FASE 2: ", erro)

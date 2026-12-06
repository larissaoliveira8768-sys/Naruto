
extends Area2D

var chakra := 10
var pontos := 10

func _ready():
	body_entered.connect(_on_body_entered)


func _on_body_entered(body):
	if body.is_in_group("player"):
		body.adicionar_chakra(chakra)
		Globals.score += pontos
		Globals.chakra += chakra

		set_deferred("monitoring", false)
		queue_free()

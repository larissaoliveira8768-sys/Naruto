
extends Control

@onready var chakras_couter: Label = $conteiner/chakras_container/chakras_couter
@onready var score_couter: Label = $conteiner/score_conteiner/score_couter


func _ready():
	atualizar_contadores()


func _process(delta: float) -> void:
	atualizar_contadores()


func atualizar_contadores():
	chakras_couter.text = str("%4d" % Globals.chakra)
	score_couter.text = str("%6d" % Globals.score)

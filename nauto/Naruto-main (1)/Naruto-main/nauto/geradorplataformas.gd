
extends Node2D

@export var plataforma_cena: PackedScene
@export var chakra_cena: PackedScene
@export var inimigo_facil_cena: PackedScene
@export var inimigo_medio_cena: PackedScene

@export var quantidade_plataformas: int = 8

@export var variacao_altura: float = 50.0
@export var altura_maxima_salto: float = 60.0

@export var limite_superior: float = 100.0
@export var limite_inferior: float = 550.0

@onready var inicio = $Inicio
@onready var final = $Final


func _ready():
	randomize()
	gerar_fase()


func gerar_fase():

	var pos_inicio = inicio.position
	var pos_final = final.position

	var altura_anterior = pos_inicio.y

	for i in range(1, quantidade_plataformas + 1):

		# Posição horizontal
		var progresso = float(i) / float(quantidade_plataformas + 1)

		var x = lerp(
			pos_inicio.x,
			pos_final.x,
			progresso
		)

		# Altura aleatória
		var altura_base = lerp(
			pos_inicio.y,
			pos_final.y,
			progresso
		)

		var y = altura_base + randf_range(
			-variacao_altura,
			variacao_altura
		)

		# Limitar distância vertical
		y = clamp(
			y,
			altura_anterior - altura_maxima_salto,
			altura_anterior + altura_maxima_salto
		)

		# Respeitar barreiras
		y = clamp(
			y,
			limite_superior,
			limite_inferior
		)

		altura_anterior = y

		var posicao = Vector2(x, y)

		# Criar plataforma
		criar_objeto(plataforma_cena, posicao)

		# Chakra: 60%
		if randf() < 0.60:
			criar_objeto(
				chakra_cena,
				posicao + Vector2(0, -45)
			)

		# 45% de chance dos dois inimigos juntos
		var juntos = randf() < 0.45

		var facil = juntos
		var medio = juntos

		if not juntos:
			facil = randf() < 0.80
			medio = randf() < 0.50

		if facil:
			criar_objeto(
				inimigo_facil_cena,
				posicao + Vector2(-30, -35)
			)

		if medio:
			criar_objeto(
				inimigo_medio_cena,
				posicao + Vector2(30, -35)
			)


func criar_objeto(cena: PackedScene, posicao: Vector2):

	if cena == null:
		return

	var objeto = cena.instantiate()

	add_child(objeto)

	objeto.position = posicao

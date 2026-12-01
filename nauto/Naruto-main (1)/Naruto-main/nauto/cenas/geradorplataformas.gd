
extends Node2D

@export var plataforma_cena: PackedScene
@export var chakra_cena: PackedScene
@export var inimigo_facil_cena: PackedScene
@export var inimigo_medio_cena: PackedScene

# Espaçamento das plataformas
@export var largura_plataforma: float = 180.0
@export var espaco_entre_plataformas: float = 90.0

# Altura
@export var variacao_altura: float = 40.0
@export var altura_maxima_salto: float = 45.0

# Limites da fase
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

	var distancia_x = abs(pos_final.x - pos_inicio.x)

	# Calcula quantas plataformas cabem
	var distancia_minima = largura_plataforma + espaco_entre_plataformas

	var quantidade = max(
		0,
		int(floor(distancia_x / distancia_minima)) - 1
	)

	var altura_anterior = pos_inicio.y

	for i in range(1, quantidade + 1):

		var progresso = float(i) / float(quantidade + 1)

		# Espaçamento horizontal uniforme
		var x = lerp(pos_inicio.x, pos_final.x, progresso)

		# Altura variada
		var altura_base = lerp(
			pos_inicio.y,
			pos_final.y,
			progresso
		)

		var y = altura_base + randf_range(
			-variacao_altura,
			variacao_altura
		)

		# Evitar diferenças grandes de altura
		y = clamp(
			y,
			altura_anterior - altura_maxima_salto,
			altura_anterior + altura_maxima_salto
		)

		y = clamp(y, limite_superior, limite_inferior)

		altura_anterior = y

		var posicao = Vector2(x, y)

		# Criar plataforma
		criar_objeto(plataforma_cena, posicao)

		# Chakra: 60%
		if randf() < 0.60:
			criar_objeto(
				chakra_cena,
				posicao + Vector2(0, -65)
			)

		# Inimigos juntos: 45%
		var juntos = randf() < 0.45

		var facil = juntos
		var medio = juntos

		if not juntos:
			facil = randf() < 0.80
			medio = randf() < 0.50

		if facil:
			criar_objeto(
				inimigo_facil_cena,
				posicao + Vector2(-45, -35)
			)

		if medio:
			criar_objeto(
				inimigo_medio_cena,
				posicao + Vector2(45, -35)
			)


func criar_objeto(cena: PackedScene, posicao: Vector2):

	if cena == null:
		return

	var objeto = cena.instantiate()

	add_child(objeto)

	objeto.position = posicao

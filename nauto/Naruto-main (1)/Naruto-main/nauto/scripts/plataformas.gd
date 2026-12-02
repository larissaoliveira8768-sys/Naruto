
extends Node2D

@export var plataforma_cena: PackedScene
@export var plataforma_final_cena: PackedScene
@export var chakra_cena: PackedScene
@export var inimigo_facil_cena: PackedScene
@export var inimigo_medio_cena: PackedScene

@export var quantidade_plataformas: int = 15

# Limites verticais da fase
@export var limite_superior: float = 100.0
@export var limite_inferior: float = 550.0

# Variação de altura
@export var variacao_altura: float = 65.0
@export var altura_maxima_por_salto: float = 90.0

# Distância dos objetos acima da plataforma
@export var distancia_objetos: float = 45.0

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

		var progresso = float(i) / float(quantidade_plataformas + 1)

		# Posição horizontal entre início e final
		var x = lerp(pos_inicio.x, pos_final.x, progresso)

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

		# Impedir mudanças muito bruscas de altura
		y = clamp(
			y,
			altura_anterior - altura_maxima_por_salto,
			altura_anterior + altura_maxima_por_salto
		)

		# Respeitar os limites da fase
		y = clamp(y, limite_superior, limite_inferior)

		altura_anterior = y

		var posicao = Vector2(x, y)

		# Criar plataforma
		criar_objeto(plataforma_cena, posicao)

		# 60% de chance de chakra
		if randf() < 0.60:
			criar_objeto(
				chakra_cena,
				posicao + Vector2(0, -distancia_objetos)
			)

		# 45% de chance de aparecerem os dois inimigos
		var juntos = randf() < 0.45

		var facil = false
		var medio = false

		if juntos:
			facil = true
			medio = true
		else:
			facil = randf() < 0.80
			medio = randf() < 0.50

		# Inimigo fácil
		if facil:
			criar_objeto(
				inimigo_facil_cena,
				posicao + Vector2(-30, -distancia_objetos)
			)

		# Inimigo médio
		if medio:
			criar_objeto(
				inimigo_medio_cena,
				posicao + Vector2(30, -distancia_objetos)
			)

	# Criar plataforma final
	criar_objeto(plataforma_final_cena, pos_final)


func criar_objeto(cena: PackedScene, posicao: Vector2):

	if cena == null:
		return

	var objeto = cena.instantiate()

	add_child(objeto)

	objeto.position = posicao

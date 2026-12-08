
extends Control

var barra_score: ProgressBar
var chakras_couter: Label
var score_couter: Label


func _ready() -> void:
	barra_score = find_child("barra_score", true, false)
	chakras_couter = find_child("chakras_couter", true, false)
	score_couter = find_child("score_couter", true, false)

	if barra_score:
		var fill := StyleBoxFlat.new()
		fill.bg_color = Color(0.95, 0.75, 0.3)
		fill.set_corner_radius_all(6)
		barra_score.add_theme_stylebox_override("fill", fill)

		var fundo := StyleBoxFlat.new()
		fundo.bg_color = Color(0.1, 0.08, 0.06, 0.85)
		fundo.set_corner_radius_all(6)
		barra_score.add_theme_stylebox_override("background", fundo)

	atualizar_contadores()


func _process(_delta: float) -> void:
	atualizar_contadores()


func atualizar_contadores() -> void:
	if chakras_couter:
		chakras_couter.text = "%d" % Globals.chakra
	if score_couter:
		score_couter.text = "%d" % Globals.score
	if barra_score:
		barra_score.max_value = 2000
		barra_score.value = float(min(Globals.score, 2000))
		

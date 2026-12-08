extends CanvasLayer

var chakra_label: Label


func _ready() -> void:
	chakra_label = find_child("ChakraLabel", true, false) as Label
	if chakra_label == null:
		push_error("ChakraLabel não encontrado dentro do HUD")
		return

	GameManager.stats_changed.connect(update_stats)
	update_stats(GameManager.stats)


func update_stats(new_stats: int) -> void:
	if chakra_label:
		chakra_label.text = "%06d" % new_stats


func _exit_tree() -> void:
	if GameManager.stats_changed.is_connected(update_stats):
		GameManager.stats_changed.disconnect(update_stats)

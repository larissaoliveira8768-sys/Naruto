extends CanvasLayer

@onready var chakra_label: Label = %ChakraLabel


func _ready() -> void:
	GameManager.stats_changed.connect(update_stats)
	update_stats(GameManager.stats)


func update_stats(new_stats: int) -> void:
	chakra_label.text = "%06d" % new_stats


func _exit_tree() -> void:
	if GameManager.stats_changed.is_connected(update_stats):
		GameManager.stats_changed.disconnect(update_stats)

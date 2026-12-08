extends Node

signal stats_changed(new_stats: int)

var stats: int = 0


func add_stats(amount: int) -> void:
	stats += amount
	stats_changed.emit(stats)


func reset_stats(valor: int = 0) -> void:
	stats = valor
	stats_changed.emit(stats)

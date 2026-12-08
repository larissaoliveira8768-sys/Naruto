extends Node
signal stats_changed (new_stats:int)

var stats: int = 0

func add_stats(amount: int) -> void:
	stats+= amount 
	stats_changed.emit(stats)

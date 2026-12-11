extends Node


var health = 3
var stars = 0

func _reset_game() -> void:
	health = 0
	stars = 0

	get_tree() .reload_current_scene()

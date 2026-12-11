extends Node

var lives := 3
var score := 0
var current_level := 1
const TOTAL_LEVELS := 2

func add_score(amount: int = 1):
	score += amount

func lose_life():
	lives -= 1
	if lives <= 0:
		game_over()
	else:
		get_tree().call_deferred("reload_current_scene")

func game_over():
	lives = 3
	score = 0
	current_level = 1
	get_tree().call_deferred("change_scene_to_file", "res://levels/level_1.tscn")

func next_level():
	current_level += 1
	if current_level > TOTAL_LEVELS:
		current_level = 1
	get_tree().call_deferred("change_scene_to_file", "res://levels/level_%d.tscn" % current_level)

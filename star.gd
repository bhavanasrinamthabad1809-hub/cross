extends Area2D

func _on_body_entered(body):
	if body.is_in_group("player"):
		GameState.add_score(1)
		MusicPlayer.play_collect()
		queue_free()

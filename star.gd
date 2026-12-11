extends Area2D

func _on_body_entered(body):
	if body.name == "player":
	Global.stars += 1
	queue_free()

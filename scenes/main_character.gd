extends CharacterBody2D

@export var speed: float = 250.0
@export var jump_velocity: float = -1700.0

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
var start_position = Vector2.ZERO


func _ready() -> void:
	add_to_group("player")
	start_position = global_position


func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity.y += gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed

	move_and_slide()

func add_star() -> void:
	Game.stars += 1
	print("stars: ", Game.stars)


func take_damage() -> void:
	Game.health -= 1
	print("hearts left: ", Game.health)

	if Game.health <= 0:
		Game.call_deferred("reset_game")
	else:
		global_position = start_position
		velocity = Vector2.ZERO

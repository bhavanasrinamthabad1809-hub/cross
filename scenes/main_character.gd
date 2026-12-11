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


extends CharacterBody2D


@export var speed: float = 250.0
@export var jump_velocity: float = -450.0


var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@export var fall_limit_y: float = 700.0

func _physics_process(delta):

	
	if not is_on_floor():
		velocity.y += gravity * delta

	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	
	var direction = Input.get_axis("ui_left", "ui_right")

	velocity.x = direction * speed

	
	move_and_slide()
	
	if global_position.y > fall_limit_y:
			get_tree().reload_current_scene()

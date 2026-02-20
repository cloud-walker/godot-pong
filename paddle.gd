extends CharacterBody2D

@export var speed: float = 400.0

func _physics_process(delta: float) -> void:
	velocity.y = 0
	if Input.is_action_pressed('ui_up'):
		velocity.y = -speed
	elif Input.is_action_pressed('ui_down'):
		velocity.y = speed
	move_and_slide()

extends RigidBody2D

@export var initial_speed: float = 500.0
@export var min_h_speed: float = 200.0


func _ready():
	start_ball()
	
func _physics_process(delta: float) -> void:
	if abs(linear_velocity.x) < min_h_speed:
		var sign_x = sign(linear_velocity.x) if linear_velocity.x != 0 else 1
		linear_velocity.x = sign_x * min_h_speed
	
	# Mantieni la velocità costante
	linear_velocity = linear_velocity.normalized() * initial_speed
	
func start_ball():
	var direction_x = 1 if randf() > 0.5 else -1
	var direction_y = randf_range(-0.7, 0.7)
	var direction = Vector2(direction_x, direction_y).normalized()
	linear_velocity = direction * initial_speed

func reset_ball():
	position = Vector2(640, 360)
	linear_velocity = Vector2.ZERO
	await get_tree().create_timer(1.0).timeout 
	start_ball()

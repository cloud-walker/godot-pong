@tool
extends StaticBody2D

@export var size = Vector2(0, 0):
	set(value):
		size = value
	
func _ready():
	$CollisionShape2D.shape.size = size

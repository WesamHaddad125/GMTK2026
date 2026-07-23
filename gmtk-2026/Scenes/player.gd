extends CharacterBody3D
class_name Player

@export var gravity: float = 20.0
@export var fall_gravity: float = 40.0
@export var run_speed: float = 200.0
@export var jump_force: float = 5.0

var current_speed: float = 0.0

func get_move_dir() -> Vector2:
	var move_dir = Input.get_vector("left", "right", "up", "down")
	
	return move_dir

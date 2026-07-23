extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	player.current_speed = player.run_speed
	
func physics_update(_delta: float) -> void:
	var move_speed = player.get_move_dir().normalized() * player.current_speed 

	player.velocity.x = move_speed.x * _delta
	player.velocity.z = move_speed.y * _delta
	
	player.move_and_slide()
	
	if not player.is_on_floor():
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("jump"):
		finished.emit(JUMPING)
	elif player.get_move_dir() == Vector2.ZERO:
		finished.emit(IDLE)

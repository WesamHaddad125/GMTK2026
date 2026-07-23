extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	player.velocity = Vector3.ZERO
	
	# play falling
	
func physics_update(_delta: float) -> void:
	var move_speed = player.get_move_dir().normalized() * player.current_speed 

	player.velocity.y -= player.fall_gravity * _delta
	player.velocity.x = move_speed.x * _delta
	player.velocity.z = move_speed.y * _delta
	player.move_and_slide()
	
	var move_dir = player.get_move_dir()
	
	# add move dir
	
	if player.is_on_floor() and move_dir == Vector2.ZERO:
		finished.emit(IDLE)
	elif player.is_on_floor() and move_dir != Vector2.ZERO:
		finished.emit(RUNNING)

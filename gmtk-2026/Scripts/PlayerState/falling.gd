extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	player.velocity = Vector3.ZERO
	
	# play falling
	
func physics_update(_delta: float) -> void:
	if not player.can_move:
		return
		
	var move_speed = player.get_move_dir().normalized() * (player.current_speed / 2)

	player.velocity.y -= player.fall_gravity * _delta
	
	var y_velocity := player.velocity.y
	var move_velocity: Vector3 = Vector3(move_speed.x, 0.0, move_speed.y)
	player.velocity.y = move_velocity.y
	player.velocity = player.velocity.lerp(move_velocity, player.acceleration * _delta)
	player.velocity.y = y_velocity
	player.move_and_slide()
	
	var move_dir = player.get_move_dir()
	
	# add move dir
	
	if player.is_on_floor() and move_dir == Vector2.ZERO:
		finished.emit(IDLE)
	elif player.is_on_floor() and move_dir != Vector2.ZERO:
		finished.emit(RUNNING)
	elif Input.is_action_just_pressed("jump") && not player.double_jumped:
		finished.emit(DOUBLE_JUMPING)

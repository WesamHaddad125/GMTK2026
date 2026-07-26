extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	player.velocity.y = player.jump_force
	player.body.scale = Vector3(0.8, 1, 1.6)
	
func physics_update(_delta: float) -> void:
	if not player.can_move:
		return
		
	var move_speed = player.get_move_dir().normalized() * (player.current_speed / 2)

	player.velocity.y -= player.gravity * _delta
	var y_velocity := player.velocity.y
	var move_velocity: Vector3 = Vector3(move_speed.x, 0.0, move_speed.y)
	player.velocity.y = move_velocity.y
	player.velocity = player.velocity.lerp(move_velocity, player.acceleration * _delta)
	player.velocity.y = y_velocity

	if player.velocity.y < 0:
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("jump") && not player.double_jumped:
		finished.emit(DOUBLE_JUMPING)
	
	player.move_and_slide()

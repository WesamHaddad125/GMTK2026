extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	player.double_jumped = true
	player.body.scale = Vector3(0.8, 1, 1.6)
	var move_dir: Vector2 = player.get_move_dir()
	var move_vel: Vector3 = Vector3(move_dir.x * player.dash_force, player.jump_force * 1.5, move_dir.y * player.dash_force)
	player.velocity = move_vel
	
func physics_update(_delta: float) -> void:
	if not player.can_move:
		return
		
	var move_speed = player.get_move_dir().normalized() * player.current_speed 

	player.velocity.y -= player.gravity * _delta
	var y_velocity := player.velocity.y
	var move_velocity: Vector3 = Vector3(move_speed.x, 0.0, move_speed.y)
	player.velocity.y = move_velocity.y
	player.velocity = player.velocity.lerp(move_velocity, player.acceleration * _delta)
	player.velocity.y = y_velocity
	
	if player.velocity.y < 0:
		finished.emit(FALLING)
	
	player.move_and_slide()

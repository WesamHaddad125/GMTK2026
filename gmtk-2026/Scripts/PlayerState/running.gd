extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	player.current_speed = player.run_speed
	player.double_jumped = false
	player.body.play("run")
	player.walk_player.play()
	
	if previous_state_path == FALLING:
		player.body.scale = Vector3(1.3, 1, 0.8)
	
func exit() -> void:
	player.walk_player.stop()
	
func physics_update(_delta: float) -> void:
	if not player.can_move:
		return
		
	var move_speed: Vector2 = player.get_move_dir().normalized() * player.current_speed 

	var y_velocity := player.velocity.y
	var move_velocity: Vector3 = Vector3(move_speed.x, 0.0, move_speed.y)
	player.velocity.y = move_velocity.y
	player.velocity = player.velocity.lerp(move_velocity, player.acceleration * _delta)
	player.velocity.y = y_velocity
	
	player.move_and_slide()
	
	if not player.is_on_floor():
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("jump"):
		finished.emit(JUMPING)
	elif player.get_move_dir() == Vector2.ZERO:
		finished.emit(IDLE)
	elif Input.is_action_just_pressed("attack"):
		finished.emit(ATTACK_1)

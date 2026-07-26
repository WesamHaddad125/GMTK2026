extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	player.velocity = Vector3.ZERO
	player.double_jumped = false
	player.body.play("idle")
	
	if previous_state_path == FALLING:
		player.body.scale = Vector3(1.3, 1, 0.8)
	
func physics_update(_delta: float) -> void:
	if not player.can_move:
		return
		
	player.velocity.y -= player.gravity * _delta
	player.move_and_slide()
	
	var move_dir = player.get_move_dir()
	
	if not player.is_on_floor():
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("jump"):
		finished.emit(JUMPING)
	elif player.is_on_floor() and move_dir != Vector2.ZERO:
		finished.emit(RUNNING)
	elif Input.is_action_just_pressed("attack"):
		finished.emit(ATTACK_1)

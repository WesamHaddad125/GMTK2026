extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	player.velocity.y = player.jump_force
	
func physics_update(_delta: float) -> void:
	var move_speed = player.get_move_dir().normalized() * player.current_speed 

	player.velocity.y -= player.gravity * _delta
	player.velocity.x = move_speed.x * _delta
	player.velocity.z = move_speed.y * _delta
	
	if player.velocity.y < 0:
		finished.emit(FALLING)
	
	player.move_and_slide()

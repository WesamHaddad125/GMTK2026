extends PlayerState

var attack_queued: bool = false

func enter(previous_state_path: String, data := {}) -> void:
	player.can_move = false
	player.animation_player.animation_finished.connect(_on_animation_finished)
	player.animation_player.play("attack_3")
	player.attack_3_player.play()
	if not player.object_encountered and not player.attack_started_still:
		var dash_velocity: Vector3 = Vector3(player.last_move_dir.x, 0.0, 0.0) * player.attack_dash_force
		player.velocity = dash_velocity
	else:
		player.velocity = Vector3.ZERO
		
func physics_update(_delta: float) -> void:
	player.move_and_slide()

func exit() -> void:
	player.animation_player.animation_finished.disconnect(_on_animation_finished)
	player.can_move = true
	player.animation_player.play("attack_3_reset")
	player.object_encountered = false
	player.attack_started_still = false
	
func _on_animation_finished(anim_name: StringName) -> void:
	finished.emit(IDLE)

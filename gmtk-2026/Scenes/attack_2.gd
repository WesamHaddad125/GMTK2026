extends PlayerState

var attack_queued: bool = false

func enter(previous_state_path: String, data := {}) -> void:
	attack_queued = false
	player.can_move = false
	player.animation_player.animation_finished.connect(_on_animation_finished)
	player.animation_player.play("attack_2_new")
	var dash_velocity: Vector3 = Vector3(player.last_move_dir.x, 0.0, 0.0) * player.attack_dash_force
	player.velocity += dash_velocity

func exit() -> void:
	player.animation_player.animation_finished.disconnect(_on_animation_finished)
	if not attack_queued:
		player.can_move = true
func physics_update(_delta: float) -> void:
	if Input.is_action_just_pressed("attack"):
		attack_queued = true
	player.move_and_slide()
	
func _on_animation_finished(anim_name: StringName) -> void:
	if attack_queued:
		finished.emit(ATTACK_3)
	else:
		# check other
		finished.emit(IDLE)

extends PlayerState

var attack_queued: bool = false

func enter(previous_state_path: String, data := {}) -> void:
	attack_queued = false
	player.can_move = false
	player.animation_player.animation_finished.connect(_on_animation_finished)
	player.animation_player.play("attack_1_new")
	var move_dir = player.get_move_dir()
	player.attack_player.play()
	
	if move_dir == Vector2.ZERO:
		player.attack_started_still = true
	
	if not player.object_encountered and not player.attack_started_still:
		var dash_velocity: Vector3 = Vector3(player.get_move_dir().x, 0.0, 0.0) * player.attack_dash_force
		player.velocity = dash_velocity
	else:
		player.velocity = Vector3.ZERO
func exit() -> void:
	player.animation_player.animation_finished.disconnect(_on_animation_finished)
	if not attack_queued:
		player.object_encountered = false
		player.can_move = true
		player.animation_player.play("attack_1_reset_new")
		player.attack_started_still = false
		await player.animation_player.animation_finished
	
func physics_update(_delta: float) -> void:
	if Input.is_action_just_pressed("attack"):
		attack_queued = true
	player.move_and_slide()
	
func _on_animation_finished(anim_name: StringName) -> void:
	if attack_queued:
		finished.emit(ATTACK_2)
	else:
		# check other
		finished.emit(IDLE)

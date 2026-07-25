extends RigidBody3D
class_name CoinGear

@onready var player_detector: Area3D = $PlayerDetector
@onready var audio_player: AudioStreamPlayer3D = $AudioStreamPlayer3D


@export var move_speed = 50
@export var far_move_speed = 150

var dist_threshold_reached:bool = false

var dir_to_player: Vector3 = Vector3.ZERO
var player: Player
func _ready() -> void:
	player_detector.body_entered.connect(_on_player_near)
	
func _physics_process(delta: float) -> void:
	if dir_to_player != Vector3.ZERO:
		dir_to_player = (player.pickup_area.global_position - global_position)
		
		if player.pickup_area.global_position.distance_to(global_position) > 50 or dist_threshold_reached:
			dist_threshold_reached = true
			linear_velocity = dir_to_player.normalized() * far_move_speed
		else:
			linear_velocity = dir_to_player.normalized() * move_speed
		
		
func _on_player_near(body: Node3D) -> void:
	if body is Player:	
		await get_tree().create_timer(0.7).timeout
		dir_to_player = (body.pickup_area.global_position - global_position).normalized()
		player = body
		set_collision_mask_value(2, false)
		
		

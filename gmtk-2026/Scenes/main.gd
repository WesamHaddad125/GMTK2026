extends Node3D

@export var player: Player
@export var fall_detector: Area3D

func _ready() -> void:
	fall_detector.body_entered.connect(_player_fell)
	
func _player_fell(body: Node3D) -> void:
	if body is Player:
		body.global_position = body.spawn_point.global_position

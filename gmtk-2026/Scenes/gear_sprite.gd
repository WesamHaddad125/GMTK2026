extends Node3D

@export var speed: float = 6
@export var delay: float = 0
@export var direction: int = 1
var rotate_tween: Tween

func _ready() -> void:
	await get_tree().create_timer(delay).timeout
	rotate_tween = create_tween()
	rotate_tween.set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_LINEAR)
	rotate_tween.set_loops()
	rotate_tween.tween_property(self, "rotation:y", deg_to_rad(360*direction), speed).as_relative()

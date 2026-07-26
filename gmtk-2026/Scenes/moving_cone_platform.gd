extends AnimatableBody3D

@export var move_distance: float = 100
@export var speed: float = 8
@export var delay: float = 0
var move_tween: Tween
var start_pos: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(delay).timeout
	start_pos = global_position.z
	move_tween = create_tween()
	move_tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
	move_tween.tween_property(self, "global_position:z", start_pos + move_distance, speed)
	move_tween.tween_property(self, "global_position:z", start_pos, speed)
	move_tween.set_loops()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

extends AnimatableBody3D

var rotate_tween: Tween

func _ready() -> void:
	rotate_tween = create_tween()
	rotate_tween.set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_LINEAR)
	rotate_tween.set_loops()
	rotate_tween.tween_property(self, "rotation:z", deg_to_rad(360), 6).as_relative()

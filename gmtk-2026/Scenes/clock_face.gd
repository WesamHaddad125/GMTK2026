extends Node3D
class_name ClockFace

var tween: Tween
@onready var clock_big_hand: Node3D = $ClockBigHand
@onready var clock_small_hand: Node3D = $ClockSmallHand

var current_rotation: float = 0
var degrees_per_hour: float = 360 / 12


func reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween()


func rotate_clock(hours: int) -> void:
	var final_rotation = current_rotation + degrees_per_hour * hours
	current_rotation += degrees_per_hour * hours
	var minute_hand_rotation = hours * 360.0
	reset_tween()
	
	tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
	tween.set_parallel(true)
	tween.tween_property(clock_big_hand, "rotation:y", deg_to_rad(final_rotation), 5).as_relative()
	tween.tween_property(clock_small_hand, "rotation:y", deg_to_rad(minute_hand_rotation), 5).as_relative()

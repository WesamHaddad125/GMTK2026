extends Node3D
class_name ClockFace

var tween: Tween
@onready var clock_big_hand: Node3D = $ClockBigHand
@onready var clock_small_hand: Node3D = $ClockSmallHand
@onready var camera: PhantomCamera3D = $Camera
@onready var dropoff_area: Area3D = $"Dropoff Area"

@export var time_to_turn: float = 2.0

var current_rotation: float = 0
var degrees_per_hour: float = 360 / 12

func _ready() -> void:
	dropoff_area.body_entered.connect(_on_gear_drop_off)

func _on_gear_drop_off(body: Node3D) -> void:
	if body is Player:
		if body.gears_collected != 0:
			camera.priority = 2
			await camera.tween_completed
			rotate_clock(body.gears_collected)
			await get_tree().create_timer(time_to_turn * (body.gears_collected / 3.0) + 2).timeout
			body.gears_collected = 0
			camera.priority = 0

func reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween()

func get_current_time() -> int:
	return 12 - (current_rotation / degrees_per_hour)

func rotate_clock(hours: int) -> void:
	var final_rotation = degrees_per_hour * hours
	current_rotation += degrees_per_hour * hours
	var minute_hand_rotation = hours * 360.0
	print(get_current_time())
	reset_tween()
	
	tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
	tween.set_parallel(true)
	tween.tween_property(clock_big_hand, "rotation:y", deg_to_rad(-final_rotation), time_to_turn * (hours / 3.0)).as_relative()
	tween.tween_property(clock_small_hand, "rotation:y", deg_to_rad(-minute_hand_rotation), time_to_turn * (hours / 3.0)).as_relative()
	
	await tween.finished

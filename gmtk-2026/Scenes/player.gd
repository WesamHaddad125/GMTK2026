extends CharacterBody3D
class_name Player

@onready var body: Sprite3D = $Body

@export var gravity: float = 20.0
@export var fall_gravity: float = 40.0
@export var run_speed: float = 200.0
@export var acceleration: float = 20.0
@export var jump_force: float = 5.0
@export var rotation_speed: float = 0.3
@export var dash_force: float = 10
@export var clock: ClockFace

var current_dir: int = 1
var last_move_dir: Vector2 = Vector2.ZERO
var current_speed: float = 0.0
var tween: Tween
var double_jumped: bool = false

func reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween()

func get_move_dir() -> Vector2:
	var move_dir = Input.get_vector("left", "right", "up", "down")
	
	return move_dir

func _physics_process(delta: float) -> void:
	var move_dir: Vector2 = get_move_dir()
	
	if move_dir != Vector2.ZERO:
		last_move_dir = move_dir
	
	print(last_move_dir)
	if move_dir.x < 0 && current_dir == 1:
		current_dir = -1
		reset_tween()
		tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)
		tween.tween_property(body, "rotation:y", deg_to_rad(180), rotation_speed)
	elif move_dir.x > 0 && current_dir == -1:
		current_dir = 1
		reset_tween()
		tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)
		tween.tween_property(body, "rotation:y", deg_to_rad(0), rotation_speed)
		print("turned right")

extends Node3D

@export var player: Player
@export var fall_detector: Area3D

@onready var total_gears: Label = $"CanvasLayer/GearsCollected/HBoxContainer/Total Gears"
@onready var clock_face: ClockFace = $ClockFace
@onready var total_money: Label = $CanvasLayer/CoinGearsCollected/HBoxContainer/TotalMoney
@onready var start_end_game_cam: PhantomCamera3D = $StartEndGameCam
@onready var gear_spawn: Marker3D = $GearSpawn
@onready var pause: CanvasLayer = $Pause

func _ready() -> void:
	player.can_move = false
	await get_tree().create_timer(2).timeout
	start_end_game_cam.priority = 0
	await player.camera.tween_completed
	player.can_move = true
	
	fall_detector.body_entered.connect(_player_fell)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func _input(event):
	if event.is_action_pressed("ui_cancel") and get_tree().paused:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		pause.hide()
		get_tree().paused = false
	elif event.is_action_pressed("ui_cancel") and not get_tree().paused:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		pause.show()
		get_tree().paused = true
	
func _player_fell(body: Node3D) -> void:
	if body is Player:
		body.global_position = body.spawn_point.global_position

func _process(delta: float) -> void:
	if clock_face:
		total_gears.text = str((12 - clock_face.get_current_time())/2) + " / 6"
	total_money.text = str(player.coins_collected) + " / 500"
	
	
func _on_button_pressed() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	pause.hide()
	get_tree().paused = false

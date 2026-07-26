extends CharacterBody3D
class_name Player

signal pickup(item: Item)

const GEAR = preload("uid://1ti5jwnqd6yi")

@onready var body: AnimatedSprite3D = $Body
@onready var gear_collect_position: Marker3D = $GearCollectPosition
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var pickup_area: Area3D = $PickupArea
@onready var hitbox: Area3D = $Body/HandPivot/Hand/Weapon/Hitbox
@onready var camera_pivot: Node3D = $CameraPivot
@onready var camera: PhantomCamera3D = $CameraPivot/PhantomCamera3D
@onready var shadow_cast: RayCast3D = $ShadowCast
@onready var shadow: MeshInstance3D = $Shadow
@onready var attack_player: AudioStreamPlayer3D = $AttackPlayer
@onready var walk_player: AudioStreamPlayer3D = $WalkPlayer
@onready var attack_3_player: AudioStreamPlayer3D = $Attack3Player


@export var gravity: float = 20.0
@export var fall_gravity: float = 40.0
@export var run_speed: float = 100.0
@export var acceleration: float = 20.0
@export var jump_force: float = 5.0
@export var rotation_speed: float = 0.3
@export var dash_force: float = 10
@export var attack_dash_force: float = 12
@export var clock: ClockFace
@export var spawn_point: Node3D
@export var gear_spawn: Node3D
@export var gear_spawn_cam: PhantomCamera3D
@export var coins_collected: int = 0
@export var gears_collected: int = 0
var current_dir: int = 1
var last_move_dir: Vector2 = Vector2.ZERO
var current_speed: float = 0.0
var tween: Tween
var double_jumped: bool = false

var can_move: bool = true


var object_encountered: bool = false
var attack_started_still: bool = false
var gear_spawned: bool = false

func _ready() -> void:
	global_position = spawn_point.global_position
	pickup.connect(_on_pickup)
	pickup_area.body_entered.connect(_on_coin_pickup)
	hitbox.body_entered.connect(_on_hit)

func reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween()

func get_move_dir() -> Vector2:
	var move_dir: Vector2
	if camera_pivot.rotation_degrees.y == 180:
		move_dir = Input.get_vector("right", "left", "down", "up")
	else:
		move_dir = Input.get_vector("left", "right", "up", "down")

	return move_dir
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("rotate_camera"):
		var rotation_tween: Tween = create_tween()
		rotation_tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)
		if camera_pivot.rotation_degrees.y == 180:
			rotation_tween.tween_property(camera_pivot, "rotation:y", deg_to_rad(0), rotation_speed / 2)
		else:
			rotation_tween.tween_property(camera_pivot, "rotation:y", deg_to_rad(180), rotation_speed / 2)
		
		
func _physics_process(delta: float) -> void:
	cast_shadow(delta)
	
	body.scale.x = move_toward(body.scale.x, 1, delta * 2)
	body.scale.z = move_toward(body.scale.z, 1, delta * 0.7)
	
	var move_dir: Vector2 = get_move_dir()
	
	if move_dir != Vector2.ZERO:
		last_move_dir = move_dir
	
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

func _on_pickup(item: Item) -> void:
	walk_player.stop()
	match (item.type):
		Global.ItemType.ClockGear:
			gears_collected += 1
			
func _on_coin_pickup(body: Node3D) -> void:
	if body is CoinGear:
		coins_collected += 1
		body.audio_player.play()
		await body.audio_player.finished
		
		body.queue_free()
		if coins_collected >= 500 and not gear_spawned:
			gear_spawn_cam.priority = 3
			gear_spawned = true
			can_move = false
			await gear_spawn_cam.tween_completed
			await get_tree().create_timer(0.5).timeout
			var new_gear: Node3D = GEAR.instantiate()
			get_tree().root.get_node("Main").add_child(new_gear)
			new_gear.global_position = gear_spawn.global_position
			await get_tree().create_timer(2).timeout
			gear_spawn_cam.priority = 0
			await camera.tween_completed
			can_move = true
			
		
func _on_hit(body:Node3D) -> void:
	if body is Barrel:
		object_encountered = true
		body.hit()
		
func cast_shadow(delta: float) -> void:
	var floor: Node3D = shadow_cast.get_collider()
	if floor:
		shadow.global_position.y = shadow_cast.get_collision_point().y

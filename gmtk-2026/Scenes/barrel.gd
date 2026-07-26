extends StaticBody3D
class_name Barrel

@export var health: int = 3
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var hit_audio: AudioStreamPlayer3D = $HitAudio
@onready var break_audio: AudioStreamPlayer3D = $BreakAudio
@onready var sprite_3d: Sprite3D = $Sprite3D


const COIN_GEAR = preload("uid://b28edvjij50ik")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func hit() -> void:
	animation_player.play("hit")
	await animation_player.animation_finished
	health -= 1
	
	if health <= 0:
		
		var coins_dropped: int = randi_range(15, 30)
		for coin in range(coins_dropped):
			var coin_obj: CoinGear = COIN_GEAR.instantiate()
			var rand_dir: Vector3 = Vector3(randf(), randf(), randf())
			get_tree().root.add_child(coin_obj)
			coin_obj.global_position = global_position + Vector3(randf(), randf(), randf())
			coin_obj.apply_central_impulse(rand_dir * 500)
			
		break_audio.play()
		sprite_3d.hide()
		await break_audio.finished
		queue_free()
	else:
		hit_audio.play()
	
	animation_player.play_backwards("hit")

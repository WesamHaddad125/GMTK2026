extends Area3D

@onready var sprite: Node3D = $Sprite

@export var item: Item

var rotation_tween: Tween
var position_tween: Tween
var collect_tween: Tween
@onready var audio_player: AudioStreamPlayer3D = $AudioStreamPlayer3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rotation_tween = create_tween()
	rotation_tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
	rotation_tween.set_loops()
	rotation_tween.tween_property(sprite, "rotation:y", deg_to_rad(360), 3).as_relative()

	position_tween = create_tween()
	position_tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
	position_tween.tween_property(sprite, "position:y", 3, 2)
	position_tween.tween_property(sprite, "position:y", 0, 2)
	position_tween.set_loops()
	
	body_entered.connect(_on_player_pickup)
	
func _on_player_pickup(body: Node3D) -> void:
	if body is Player:
		body.pickup.emit(item)
		body.can_move = false
		
		# maybe collection photo?
		body.body.play("idle")
		collect_tween = create_tween()
		audio_player.play()
		collect_tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
		collect_tween.tween_property(self, "global_position", body.gear_collect_position.global_position, 2.67)
		
		await collect_tween.finished
		
		body.can_move = true
		position_tween.kill()
		rotation_tween.kill()
		queue_free()

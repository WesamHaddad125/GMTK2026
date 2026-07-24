extends Node3D

@onready var sprite_3d: Sprite3D = $Sprite3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite_3d.scale = sprite_3d.scale * randf_range(4, 8)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

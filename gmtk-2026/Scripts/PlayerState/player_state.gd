class_name PlayerState extends State

const IDLE = "Idle"
const RUNNING = "Running"
const FALLING = "Falling"
const JUMPING = "Jumping"
const DOUBLE_JUMPING = "DoubleJumping"

const ATTACK_1 = "Attack1"
const ATTACK_2 = "Attack2"
const ATTACK_3 = "Attack3"
 
var player : Player

func _ready() -> void:
	await owner.ready
	player = owner as Player
	assert(player != null, "The PlayerState state type must be used only in the player scene. It needs the owner to be a player node")

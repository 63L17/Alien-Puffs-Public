class_name PlayerState extends State

const ONGROUND = "ONGROUND"
const JUMP = "JUMP"
const FALL = "FALL"
const CLIMB = "CLIMB"

const NORMAL = "NORMAL"
const HURT = "HURT"
const DEAD = "DEAD"
const INVINCIBLE = "INVINCIBLE"

var p: Player

func _ready() -> void:
	await owner.ready
	p = owner as Player
	assert(p != null, "The PlayerState state type must be used only in the player scene. It needs the owner to be a Player node.")
	
	

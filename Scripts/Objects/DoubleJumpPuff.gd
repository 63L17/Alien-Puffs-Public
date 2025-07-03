extends "res://Scripts/Objects/CornPuff.gd"

@onready var debug = get_node("/root/Main/Camera2D/Debug/debug_doublejumpability")

func collect_effect() -> void:
	player.ability_doublejump = 1
	player.update_sprite()
	debug.set_pressed_no_signal(true)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)

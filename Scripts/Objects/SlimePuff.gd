extends "res://Scripts/Objects/CornPuff.gd"

@onready var debug = get_node("/root/Main/Camera2D/Debug/debug_slimeability")

func collect_effect() -> void:
	player.ability_slime = true
	player.update_sprite()
	if debug != null: # sometimes causes crash, so added conditional :3
		debug.set_pressed_no_signal(true) 
	else:
		print("Code: 'debug.set_pressed_no_signal(true)' run on null value")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)

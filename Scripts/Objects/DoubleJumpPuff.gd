extends "res://Scripts/Objects/CornPuff.gd"

@export var debug: CheckButton

func collect_effect() -> void:
	player.ability_doublejump = 1
	#player.texture to be implemented in Player.gd
	debug.set_pressed_no_signal(true)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)

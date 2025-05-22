extends "res://Scripts/Objects/CornPuff.gd"

func collect_effect() -> void:
	pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)

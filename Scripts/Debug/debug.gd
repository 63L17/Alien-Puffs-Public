extends Control

func _ready() -> void:
	if(!OS.is_debug_build()) : set_visible(false)

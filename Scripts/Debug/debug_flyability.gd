extends "res://Scripts/Debug/debug_toggle.gd"


func _toggled(toggled_on: bool) -> void:
	if toggled_on : player.ability_fly = 1
	else: player.ability_fly = 0
	release_focus()

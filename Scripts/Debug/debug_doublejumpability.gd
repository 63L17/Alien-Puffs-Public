extends "res://Scripts/Debug/debug_toggle.gd"


func _toggled(toggled_on: bool) -> void:
	if toggled_on : player.ability_doublejump = 1
	else: player.ability_doublejump = 0
	release_focus()

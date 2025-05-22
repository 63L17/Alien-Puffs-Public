extends "res://Scripts/Debug/debug_toggle.gd"
	
func _toggled(toggled_on: bool) -> void:
	if toggled_on : player.ability_slime = true
	else: player.ability_slime = false
	release_focus()

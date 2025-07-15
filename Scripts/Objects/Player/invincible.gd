extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	# sprite blinks
	await get_tree().create_timer(1).timeout
	finished.emit("NORMAL")
	
func update(delta: float) -> void:
	pass

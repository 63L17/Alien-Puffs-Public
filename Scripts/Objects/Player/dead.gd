extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	#p.animation_p.play("death")
	pass

func update(delta: float) -> void:
	p.position = p.respawn_position
	p.health = 5
	p.sfx_death.play()
	finished.emit("NORMAL")

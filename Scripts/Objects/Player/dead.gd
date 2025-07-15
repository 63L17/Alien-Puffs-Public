extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	#p.animation_p.play("death")
	p.death_particles.emitting = true
	await get_tree().create_timer(p.RESPAWN_DELAY).timeout
	p.health = 5
	p.sfx_death.play()
	p.position = p.current_checkpoint_position
	finished.emit("NORMAL")

func update(delta: float) -> void:
	pass

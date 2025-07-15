extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	#print("current state: JUMP")
	#p.animation_p.play("jump")
	p.velocity.y = p.JUMP_VELOCITY
	p.jump_count -= 1
	#p.sfx_jump.play()
	finished.emit("FALL")

func physics_update(delta: float) -> void:
	pass
	
	

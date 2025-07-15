extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	#p.animation_p.play("hurt")
	p.health -= 1

func update(delta: float) -> void:
	if p.health <= 0:
		finished.emit("DEAD")
	else:
		finished.emit("INVINCIBLE")
	
	
	
	

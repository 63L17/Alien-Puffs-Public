extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	pass

func update(delta: float) -> void:
	var ground_type = p.get_ground_type()
	match ground_type:
		"tar":
			finished.emit("DEAD")
		"slime":
			if(!p.ability_slime): 
				finished.emit("HURT")
		_:
			pass 

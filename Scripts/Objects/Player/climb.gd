extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	print("current state: CLIMB")
	p.jump_count = p.max_jump_count - 1
	#p.animation_p.play("climb")

func physics_update(delta: float) -> void:
	if p.direction:
		p.velocity.x = move_toward(p.velocity.x, p.direction * p.LADDER_SPEED, p.ACCELERATION * delta)
	else:
		p.velocity.x = move_toward(p.velocity.x, 0, p.DECELERATION * delta)	
	#  vertical motion on ladder
	if Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_accept"):
		p.velocity.y = -p.SPEED
	elif Input.is_action_pressed("ui_down"):
		p.velocity.y = p.SPEED
	else:
		p.velocity.y = 0  # Stay on ladder when no vertical input thanks gpt
	
	p.move_and_slide()
	
	# STATE CHANGE
	if !p.is_on_ladder():
		finished.emit("FALL")
	elif Input.is_action_just_pressed("ui_accept") and p.can_jump():
		finished.emit("JUMP")

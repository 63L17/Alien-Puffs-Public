extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	print("current state: FALL")
	if previous_state_path == "ONGROUND":
		p.coyote_timer.start()
	#p.animation_p.play("fall")

func physics_update(delta: float) -> void:
	if p.direction:
		p.velocity.x = move_toward(p.velocity.x, p.direction * p.SPEED, p.ACCELERATION * delta)
	
	if p.velocity.y < 0 && !Input.is_action_pressed("ui_accept"):
		p.velocity.y += p.get_gravity().y * p.JUMP_TERMINATION_MULTIPLIER * delta
	else:
		p.velocity += (p.get_gravity() - Vector2(0, 7.0)) * delta
	
	p.move_and_slide()
	
	# STATE CHANGE
	if Input.is_action_just_pressed("ui_accept") and p.can_jump():
		finished.emit("JUMP")
	elif p.is_on_floor():
		finished.emit("ONGROUND")
	elif p.is_on_ladder():
		finished.emit("CLIMB")

func _on_coyote_timer_timeout() -> void:
	p.jump_count -= 1

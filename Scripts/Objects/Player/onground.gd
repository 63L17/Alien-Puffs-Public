## TODO: add damp
extends PlayerState

# 子状态名作为 key，数字或其他值为 value（可选）
func enter(_previous_state_path: String, _data := {}) -> void:
	#print("current state: ONGROUND")
	substate_map = {
		"idle": 0,
		"run": 1,
		"climb": 2
	}
	if not p.is_on_floor_or_ladder():
		finished.emit("FALL")
	
	set_substate("idle")
	
	# jump count restored
	p.coyote_timer.stop()
	p.jump_count = p.max_jump_count
	

func physics_update(delta: float) -> void:
	
	p.was_on_floor = p.is_on_floor_or_ladder()

	p.move_and_slide()
	
	# change to other states
	if Input.is_action_just_pressed("ui_accept") and p.can_jump():
		finished.emit("JUMP")
	elif !p.is_on_floor_or_ladder():
		finished.emit("FALL")
	
	# change to sub states
	if p.is_on_ladder() and (Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_accept")):
		set_substate("climb")
		climb_physics_update(delta)
		return
	elif is_equal_approx(p.direction, 0.0):
		set_substate("idle")
		run_physics_update(delta)
	elif p.direction:
		# run
		set_substate("run")
		run_physics_update(delta)
	else: 
		set_substate("idle")
		run_physics_update(delta)

func _on_substate_enter(substate):
	match substate:
		"idle":
			#p.animation_player.play("idle")
			#print("idle")
			pass
		"run":
			#Ben's code <3
			p.get_node("Sprite2D").flip_h = p.direction < 0
			#p.animation_player.play("run")
			#print("run")
		"climb":
			#p.animation_player.play("climb")
			#print("climb")
			pass

		
func idle_physics_update(delta: float) -> void:
	#p.velocity.x = move_toward(p.velocity.x, 0, p.DECELERATION * delta)	
	pass
	
func run_physics_update(delta: float) -> void:
	p.velocity.x = move_toward(p.velocity.x, p.direction * p.SPEED, p.ACCELERATION * delta)

func climb_physics_update(delta: float) -> void:
	#  vertical motion on ladder
	if Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_accept"):
		p.velocity.y = -p.SPEED
	elif Input.is_action_pressed("ui_down"):
		p.velocity.y = p.SPEED
	else:
		p.velocity.y = 0  # Stay on ladder when no vertical input thanks gpt

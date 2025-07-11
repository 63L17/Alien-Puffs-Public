extends CharacterBody2D

#speed = 300.0
const SPEED = 300.0
const JUMP_VELOCITY = -440.0
const JUMP_TERMINATION_MULTIPLIER = 3
const ACCELERATION = 1700.0
const DECELERATION = 600.0
var RESPAWN_DELAY := 0.2  # in seconds



@onready var tilemaps: Array[TileMapLayer] = [
	get_node("/root/Main/Level/GroundFunctionalLayer"),
	get_node("/root/Main/Level/FrontFunctionalLayer")
]
@onready var coyote_timer = $CoyoteTimer
@onready var sprite = $Sprite2D
@onready var slime_overlay = get_node("/root/Main/Camera2D/SlimeOverlay")
@onready var respawn_position = position

var ability_slime = false
var ability_doublejump:int = 0
var ability_fly:int = 0
var ground_type
var on_ladder
var dying = false


@onready var sfx_jump: AudioStreamPlayer = $Audio/sfxJump
@onready var sfx_death: AudioStreamPlayer = $Audio/sfxDeath

@onready var death_particles: CPUParticles2D = $DeathParticles

var jump_counter:int = 0
var tween : Tween # for slime overlay	

func _ready() -> void:
	slime_overlay.energy = 0.0 # slime start invisible
	tween = create_tween()
	set_checkpoint(0, position)
	death_particles.emitting = false

func _physics_process(delta: float) -> void:
	if dying:
		return
	var current_damp = tilemaps[0].get_tile_custom_float_value(tilemaps[0].local_to_map(position), "damp")
	#HELP ME!!! 
	#TODO: double jump doesnt work off ladders, smh not too big ofand issue
	#TODO: make the ladder toranslpart trans parent so it can go in the slime
	#TODO: make the ladder look good, if only I had a cute artist gf...
	
	#kinda placeholder ground roughness can be implemented in the future
	var ground_roughness = 0


	if on_ladder:
		ladder_process()
	else:
		#idk why I have this gpt said so so...
		if velocity.y < 0 && !Input.is_action_pressed("ui_accept"):
			velocity.y += get_gravity().y * JUMP_TERMINATION_MULTIPLIER * delta
		else:
			if current_damp != null : velocity += (get_gravity() - Vector2(0, 7.0)) * delta
			else : velocity += get_gravity() * delta

	current_damp += ground_roughness
		
	# jumping
	var is_on_floor_coyote:bool = is_on_floor_or_ladder() or (!coyote_timer.is_stopped())
	
	#初始位置判断 <- ahh I understand now!!
	#on floor
	if is_on_floor_coyote : jump_counter = 0
	#falling (without jumping)
	elif jump_counter == 0 and velocity.y > 0 : jump_counter = 1
	
	if Input.is_action_just_pressed("ui_accept") and jump_counter < ability_doublejump + ability_fly * 999 + 1:
		velocity.y = JUMP_VELOCITY
		jump_counter += 1
		sfx_jump.play()
		

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
	#Ben's code <3
		$Sprite2D.flip_h = direction < 0
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION * delta)
	elif is_on_floor_or_ladder(): velocity.x = move_toward(velocity.x, 0, (DECELERATION + current_damp) * delta)	
	else: velocity.x = move_toward(velocity.x, 0, DECELERATION * delta)	
		
	var was_on_floor = is_on_floor_or_ladder()
	
	move_and_slide()
	
	if was_on_floor && !is_on_floor_or_ladder() && velocity.y > 0:
		coyote_timer.start()


func ladder_process() -> void:
	#  vertical motion on ladder
	if Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_accept"):
		velocity.y = -SPEED
	elif Input.is_action_pressed("ui_down"):
		velocity.y = SPEED
	else:
		velocity.y = 0  # Stay on ladder when no vertical input thanks gpt

	
func _process(_delta: float) -> void:
	# detect tiles
	var ground_type = tilemaps[0].get_tile_custom_string_value(tilemaps[0].local_to_map(position), "tile_type")
	on_ladder = false #dayo
	
	tween.kill()

	match ground_type:
		# yeah prewtty easy. idk how tween works lol
		"slime":
			if(slime_overlay.get_energy() < 1.0):
				tween = create_tween()
				tween.tween_property(slime_overlay, "energy", 1.0, 0.5) # fadein
		_:
			if(slime_overlay.get_energy() > 0):
				tween = create_tween()
				tween.tween_property(slime_overlay, "energy", 0.0, 2) # Fade out!
			
	match ground_type:
		"slime":
			if(!ability_slime): #(health -1 or something) send player back to start
				death()
		"tar":
			death()
		_:
			pass 
			
	for tilemap in tilemaps:
		var tile_pos = tilemap.local_to_map(position)
		if tilemap.get_cell_tile_data(tile_pos) != null:
			on_ladder = on_ladder or tilemap.get_tile_custom_bool_value(tile_pos, "is_ladder")

	
func update_sprite():
	if ability_slime:
		sprite.set_texture(load("res://Assets/Placeholders/Huge oiled up alien with big gyatt.png"))
	else:
		sprite.set_texture(load("res://Assets/Placeholders/alien thing.png"))
	
func is_on_floor_or_ladder() -> bool: 
	return is_on_floor() or on_ladder

func death() -> void:
	# this took a long time
	if dying:
		return
	dying = true
	

	death_particles.emitting = true
	sfx_death.play()
	await sfx_death.finished

	
	await get_tree().create_timer(RESPAWN_DELAY, true).timeout
	dying = false
	# TODO: subtract corn puffs, reset power
	
	# Stop particles
	death_particles.emitting = false
	global_position = current_checkpoint_position
	
	#isonfloorcoyote

#all bellow for checkpont

var current_checkpoint_id = 0
var current_checkpoint_position = Vector2.ZERO

func set_checkpoint(id, position):
	print('checkpoint set ID: ' + str(id) + ", Position: "+ str(position))
	current_checkpoint_position = position
	current_checkpoint_id = id
	# Optional: save other game state here

	

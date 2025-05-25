extends CharacterBody2D

#speed = 300.0
const SPEED = 300.0
const JUMP_VELOCITY = -440.0
const JUMP_TERMINATION_MULTIPLIER = 3


# 假设 tilemap 是你场景中的 TileMap 节点
@export var tilemap : TileMapLayer
@onready var coyote_timer = $CoyoteTimer
@onready var sprite = $Sprite2D

var ability_slime = false
var ability_doublejump:int = 0
var ability_fly:int = 0

var jump_counter:int = 0

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	var current_damp = tilemap.get_tile_custom_float_value(position, "damp")
	#kinda placeholder ground roughness can be implemented in the future
	var ground_roughness = 1000
	
	if velocity.y < 0 && !Input.is_action_pressed("ui_accept"):
		velocity.y += get_gravity().y * JUMP_TERMINATION_MULTIPLIER * delta
	else:
		if current_damp != null : velocity += (get_gravity() - Vector2(0, 7.0)) * delta
		else : velocity += get_gravity() * delta
		
	current_damp += ground_roughness
		
	# jumping
	var is_on_floor_coyote:bool = is_on_floor() or (!coyote_timer.is_stopped())
	
	#初始位置判断
	#on floor
	if is_on_floor_coyote : jump_counter = 0
	#falling (without jumping)
	elif jump_counter == 0 and velocity.y > 0 : jump_counter = 1
	
	if Input.is_action_just_pressed("ui_accept") and jump_counter < ability_doublejump + ability_fly * 999 + 1:
		velocity.y = JUMP_VELOCITY
		jump_counter += 1
		

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		# makes the sprite face the direction its going
		$Sprite2D.flip_h = true if direction == -1 else false
		
		if SPEED - current_damp * delta < 0 : velocity.x = 0
		else : velocity.x = direction * (SPEED - current_damp * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, current_damp * delta)
		
	var was_on_floor = is_on_floor()
	
	move_and_slide()
	
	if was_on_floor && !is_on_floor() && velocity.y > 0:
		coyote_timer.start()
	
func _process(_delta: float) -> void:
	# detect tiles
	var ground_type = tilemap.get_tile_custom_string_value(position, "tile_type")
	match ground_type:
		"slime":
			if(!ability_slime): #(health -1 or something) send player back to start
				position = Vector2(-358, 112)
		"tar":
			position = Vector2(-358, 112) #kills you immediately
		_:
			pass
	
func update_sprite():
	if ability_slime:
		sprite.set_texture(load("res://Assets/Placeholders/Huge oiled up alien with big gyatt.png"))
	else:
		sprite.set_texture(load("res://Assets/Placeholders/alien thing.png"))
	
func isonfloorcoyote() -> bool: 
	return is_on_floor() or !coyote_timer.is_stopped()

## TODO: add ben's new contents
class_name Player extends CharacterBody2D

#speed = 300.0
const SPEED = 300.0
const LADDER_SPEED = 100.0
const JUMP_VELOCITY = -440.0
const JUMP_TERMINATION_MULTIPLIER = 4
const ACCELERATION = 1700.0
const DECELERATION = 1400.0
const RESPAWN_DELAY = 0.2  # in seconds


@onready var tilemaps: Array[TileMapLayer] = [
	get_node("/root/Main/Level/GroundFunctionalLayer"),
	get_node("/root/Main/Level/FrontFunctionalLayer")
]
@onready var coyote_timer = $CoyoteTimer
@onready var sprite = $Sprite2D
@onready var slime_overlay = get_node("/root/Main/Camera2D/SlimeOverlay")
@onready var respawn_position = position
@onready var death_particles: CPUParticles2D = $DeathParticles

var ability_slime = false
var ability_doublejump:int = 0
var ability_fly:int = 0
var ground_type

var direction = 0
var max_jump_count = 1
var health = 10
var current_checkpoint_id = 0
var current_checkpoint_position = Vector2.ZERO

@onready var sfx_jump: AudioStreamPlayer = $Audio/sfxJump
@onready var sfx_death: AudioStreamPlayer = $Audio/sfxDeath

var jump_count:int = 0
var tween : Tween # for slime overlay	
var was_on_floor = true
var on_ladder = false

func _ready() -> void:
	slime_overlay.energy = 0.0 # slime start invisible
	tween = create_tween()
	set_checkpoint(0, position)
	
func _physics_process(delta: float) -> void:
	direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, DECELERATION * delta)	
	
func _process(_delta: float) -> void:
	# detect tiles
	var ground_type = get_ground_type()
	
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
	
	
func can_jump() -> bool:
	if ability_fly: return true
	elif jump_count > 0: return true
	else: return false 

func get_ground_type(tilemapID: int = 0) -> String:
	return tilemaps[tilemapID].get_tile_custom_string_value(tilemaps[tilemapID].local_to_map(position), "tile_type")

func is_on_ladder() -> bool:
	on_ladder = false
	for tilemap in tilemaps:
		var tile_pos = tilemap.local_to_map(position)
		if tilemap.get_cell_tile_data(tile_pos) != null:
			on_ladder = on_ladder or tilemap.get_tile_custom_bool_value(tile_pos, "is_ladder")
	return on_ladder
	
func is_on_floor_or_ladder() -> bool: return is_on_floor() or is_on_ladder()

func set_checkpoint(id, position):
	print('checkpoint set ID: ' + str(id) + ", Position: "+ str(position))
	current_checkpoint_position = position
	current_checkpoint_id = id

func update_sprite():
	if ability_slime:
		sprite.set_texture(load("res://Assets/Placeholders/Huge oiled up alien with big gyatt.png"))
	else:
		sprite.set_texture(load("res://Assets/Placeholders/alien thing.png"))

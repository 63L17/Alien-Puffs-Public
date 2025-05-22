extends CheckButton


@export var player : CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if(!OS.is_debug_build()) : set_visible(false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
		
	
func _toggled(toggled_on: bool) -> void:
	if toggled_on : player.ability_doublejump = 1
	else: player.ability_doublejump = 0
	release_focus()

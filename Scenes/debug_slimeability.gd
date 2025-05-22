extends CheckButton

@export var player : CharacterBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _toggled(toggled_on: bool) -> void:
	if player.ability_slime == true: player.ability_slime = false
	else: player.ability_slime = true
	release_focus()

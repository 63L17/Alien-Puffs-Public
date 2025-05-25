extends TextEdit

@export var player : CharacterBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "%d" % player.jump_counter

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	text = "%d" % player.jump_counter

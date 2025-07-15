extends TextEdit

@onready var player = get_node("/root/Main/Player")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	text = "%d" % player.jump_count

# yeah idk why but these stopped working when I made the camera a scene
# lets just ignore this, shall we?
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	text = "%d" % player.jump_count
	pass

extends Camera2D

# use the right sidebar to set the node the camera follows
@export var target: NodePath
@export var follow_speed := 5.0

var target_node

func _ready():
	target_node = get_node(target)

func _process(delta):
	if target_node:
		# took this code from online, idk how it works
		global_position = global_position.lerp(target_node.global_position, follow_speed * delta)

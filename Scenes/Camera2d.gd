extends Camera2D

@export var target: NodePath
@export var follow_speed := 5.0 # higher speed makes the camera follow they player faster <3
#5.0 is like the default if not changed in editor

var target_node # target node is defined in inspector

func _ready():
	target_node = get_node(target)

func _process(delta):
	# idk how this works, I took it off web
	global_position = global_position.lerp(target_node.global_position, follow_speed * delta)

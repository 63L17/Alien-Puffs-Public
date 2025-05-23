extends CheckButton


@onready var player = get_node("/root/Main/Player")


func _ready() -> void:
	if(!OS.is_debug_build()) : set_visible(false)

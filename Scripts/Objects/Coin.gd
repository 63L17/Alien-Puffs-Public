extends "res://Scripts/Objects/CornPuff.gd"

@onready var count = get_node("/root/Main/Camera2D/Display/coins_count")
@onready var texture = $Texture

func collect_effect() -> void:
	count.coin += 1
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)
	var random_id = randi() % 3 + 1
	texture.set_texture(load("res://Assets/Sprites/coin%d.png" % random_id))

extends "res://Scripts/Objects/CornPuff.gd"

@onready var count = get_node("/root/Main/Camera2D/Debug/coins_count")

func collect_effect() -> void:
	count.coin += 1
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)

extends Area2D

@export var checkpoint_id := 0

var is_active = false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	print("paleter found")
	if body.is_in_group("player"):
		activate_checkpoint(body)


func activate_checkpoint(player):
	is_active = true
	player.set_checkpoint(checkpoint_id, position)
	

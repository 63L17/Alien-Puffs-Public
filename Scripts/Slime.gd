extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	
	# does not run if the player is not a player
	if not body.is_in_group("Player"):
		return
		
	# debuh
	print("coin = got")
	
	# this part makes the coin look collected :3
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2.ZERO, 0.1)
	await tween.finished
	queue_free()

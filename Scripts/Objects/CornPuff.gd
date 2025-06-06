extends Area2D

@onready var player = get_node("/root/Main/Player")

func collect_effect() -> void:
	# *starts twearking HARD
	# ;-;
	pass

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	
	# does not run if the player is not a player
	if not body.is_in_group("Player"):
		return
	
	collect_effect()

	# this part makes the corn puff look collected :3
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2.ZERO, 0.1)
	await tween.finished
	queue_free()

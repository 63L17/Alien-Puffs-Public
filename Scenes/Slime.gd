
extends Area2D

func _on_body_entered(body):
	#if body.is_in_group("Player"):
		#GameManager.add_score()
	print('coin = got')
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2.ZERO, 0.1)
	await tween.finished
	queue_free()

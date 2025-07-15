extends PlayerState

var flash_timer: Timer
var flash_tween: Tween

func enter(previous_state_path: String, data := {}) -> void:
	# sprite blinks
	p.sprite.modulate = Color(1, 1, 1)  # 全白
	
	if flash_tween:
		flash_tween.kill()
	flash_tween = create_tween()
	# 每0.1秒交替可见性，持续1秒
	for i in range(15):
		flash_tween.tween_property(p.sprite, "visible", false, 0.05)
		flash_tween.tween_property(p.sprite, "visible", true, 0.05)
	
	await get_tree().create_timer(1.5).timeout
	
	p.sprite.visible = true
	p.sprite.modulate = Color(1, 1, 1)  # 恢复白色，防止残留
	finished.emit("NORMAL")
	
func update(delta: float) -> void:
	pass

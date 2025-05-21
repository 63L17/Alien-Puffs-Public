extends CharacterBody2D


const SPEED = 200.0
const JUMP_VELOCITY = -600.0

# 假设 tilemap 是你场景中的 TileMap 节点
@export var tilemap : TileMapLayer

func get_damp(local_position: Vector2) -> float:
	var cell_coords = tilemap.local_to_map(local_position)
	var tile_data = tilemap.get_cell_tile_data(cell_coords)
	print("sex")
	if not tile_data : 
		print("sex 2")
		return -1
	
	var damp_value = tile_data.get_custom_data("damp")
	if damp_value : 
		print("sex 3(lets gooooo)")
		return damp_value 

	# 如果找不到则返回默认值
	print("sex 4(should be impossible)")
	return -1  # fallback 阻尼值

func _physics_process(delta: float) -> void:
	var current_damp = get_damp(global_position)

	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	elif current_damp == -1:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	else:
		print(current_damp)
		velocity.x = move_toward(velocity.x, 0, current_damp * delta)

	move_and_slide()

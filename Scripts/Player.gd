extends CharacterBody2D


const SPEED = 200.0
const JUMP_VELOCITY = -600.0

# 假设 tilemap 是你场景中的 TileMap 节点
@export var tilemap : TileMapLayer

#获取tile的阻尼值
func get_damp(local_position: Vector2) -> float:
	#啦啦啦123
	var cell_coords := tilemap.local_to_map(local_position)
	var tile_data = tilemap.get_cell_tile_data(cell_coords)
	if tile_data == null : return 0
	
	var damp_value = tile_data.get_custom_data("damp")
	if damp_value != null : return damp_value 

	# 如果找不到则返回默认值
	print("sex 4(should be impossible)")
	return 0  # fallback 阻尼值

func _physics_process(delta: float) -> void:
	var current_damp = get_damp(position)
	#kinda placeholder ground roughness can be implemented in the future
	var ground_roughness = 500
	current_damp += ground_roughness
	
	if not is_on_floor():
		if current_damp != null : velocity += (get_gravity() - Vector2(0, 6.0)) * delta
		else : velocity += get_gravity() * delta
		

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		if SPEED - current_damp * delta < 0 : velocity.x = 0
		else : velocity.x = direction * (SPEED - current_damp * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, current_damp * delta)

	move_and_slide()
	
func _process(delta: float) -> void:
	pass
	
#TO DO: 把get_damp改写成get_tile_custom_data, 放在tilemap函数里
#添加史莱姆判定

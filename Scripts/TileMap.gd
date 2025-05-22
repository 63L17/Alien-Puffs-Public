extends TileMapLayer


func get_tile_custom_float_value(local_position: Vector2, value_name: String) -> float:
	#啦啦啦123
	var cell_coords := local_to_map(local_position)
	var tile_data = get_cell_tile_data(cell_coords)
	if tile_data == null : return 0 # 处理tile为null
	
	var custom_value = tile_data.get_custom_data(value_name)
	if custom_value != null : return custom_value # 有值，返回

	# 如果没有值则返回默认值
	print("sex 4(should be impossible)")
	return 0  # fallback

func get_tile_custom_string_value(local_position: Vector2, value_name: String) -> String:
	#啦啦啦123
	var cell_coords := local_to_map(local_position)
	var tile_data = get_cell_tile_data(cell_coords)
	if tile_data == null : return "" # 处理tile为null
	
	var custom_value = tile_data.get_custom_data(value_name)
	if custom_value != null : return custom_value # 有值，返回

	# 如果没有值则返回默认值
	print("sex 4(should be impossible)")
	return ""  # fallback

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

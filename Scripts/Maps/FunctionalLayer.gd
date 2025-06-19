extends TileMapLayer


func get_tile_custom_float_value(tile_coords: Vector2, value_name: String) -> float:
	#啦啦啦123
	var tile_data = get_cell_tile_data(tile_coords)
	if tile_data == null : return 0 # 处理tile为null
	
	var custom_value = tile_data.get_custom_data(value_name)
	if custom_value != null : return custom_value # 有值，返回

	# 如果没有值则返回默认值
	print("sex 4(should be impossible)")
	return 0  # fallback
	
func get_tile_custom_bool_value(tile_coords: Vector2, value_name: String) -> bool:
	var tile_data = get_cell_tile_data(tile_coords)
	if tile_data == null : return false # 处理tile为null
	
	var custom_value = tile_data.get_custom_data(value_name)
	if custom_value != null : return custom_value # 有值，返回

	# 如果没有值则返回默认值
	print("sex 4(should be impossible)")
	return false # fallback

func get_tile_custom_string_value(tile_coords: Vector2, value_name: String) -> String:
	var tile_data = get_cell_tile_data(tile_coords)
	if tile_data == null : return "" # 处理tile为null
	
	var custom_value = tile_data.get_custom_data(value_name)
	if custom_value != null : return custom_value # 有值，返回

	# 如果没有值则返回默认值
	print("sex 4(should be impossible)")
	return ""  # fallback

func _ready() -> void:
	pass

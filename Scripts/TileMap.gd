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
	var cell_coords := local_to_map(local_position)
	var tile_data = get_cell_tile_data(cell_coords)
	if tile_data == null : return "" # 处理tile为null
	
	var custom_value = tile_data.get_custom_data(value_name)
	if custom_value != null : return custom_value # 有值，返回

	# 如果没有值则返回默认值
	print("sex 4(should be impossible)")
	return ""  # fallback

func ramdomize_tile_texture() -> void:
	
	var ground_tiles = get_used_cells_by_id(2, Vector2i(0, 0))
	var w1 = 862
	var w2 = 100
	var w3 = 30
	var w4 = 1
	var w5 = 6
	var w6 = 1
	var tile_atlas= Vector2(0,0)
	for i in ground_tiles.size() :
		var weight = randi() % 1000 + 1
		if weight <= w1:
			tile_atlas= Vector2(0,0)
		elif weight <= w1+w2:
			tile_atlas= Vector2(1,0)
		elif weight <= w1+w2+w3:
			tile_atlas= Vector2(2,0)
		elif weight <= w1+w2+w3+w4:
			tile_atlas= Vector2(3,0)
		elif weight <= w1+w2+w3+w4+w5:
			tile_atlas= Vector2(0,1)
		else:
			tile_atlas = Vector2(1,1)
		set_cell(ground_tiles[i], 2, tile_atlas)

func _ready() -> void:
	ramdomize_tile_texture()

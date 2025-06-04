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

func set_ground_texture() -> void:
	# TODO: dict implementation
	
	var ground_tiles = get_used_cells_by_id(2, Vector2i(0, 0))
	var weight_dict = {
		# TODO: comment label each tile
		Vector2(0,0) : 862, 
		Vector2(1,0) : 100, 
		Vector2(2,0) : 30,
		Vector2(3,0) : 1,
		Vector2(0,1) : 6,
		Vector2(1,1) : 1
	}
	var weights = [862, 100, 30, 1, 6, 1]
	var tiles_vectors = [Vector2(0,0),Vector2(1,0),Vector2(2,0),Vector2(3,0),Vector2(0,1),Vector2(1,1)]

	for i in ground_tiles.size() :
		var weight = randi() % 1000 + 1

		var j = -1
		var current_weight = 0
		
		while weight >= current_weight and j < 5:
			j = j+1
			current_weight += weights[j]
			
		var tile_atlas = tiles_vectors[j]
		set_cell(ground_tiles[i], 2, tile_atlas)
		
	# set slime texture
	var slime_ground_atlas = Vector2i(3, 1)
	var slime_sky_atlas = Vector2i(2, 2)
	
	for i in ground_tiles.size() :
		var tile_coords = ground_tiles[i]
		var tile_coords_up = Vector2i(0, -1) + tile_coords
		var tile_coords_down = Vector2i(0, 1) + tile_coords
		if get_tile_custom_string_value(tile_coords_up, "tile_type") == "slime":
			set_cell(tile_coords_up, 2, slime_ground_atlas)
		if get_tile_custom_string_value(tile_coords_down, "tile_type") == "slime":
			set_cell(tile_coords_down, 2, slime_sky_atlas)
		

func _ready() -> void:
	set_ground_texture()
	

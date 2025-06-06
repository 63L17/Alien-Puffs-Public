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
	var ground_tiles = get_used_cells_by_id(2, Vector2i(0, 0))

	var weightsdict = {}
	
	var tile_main_source = get_tile_set().get_source(2)
	var tile_main_size_x = tile_main_source.get_atlas_grid_size()[0]
	var tile_main_size_y = tile_main_source.get_atlas_grid_size()[1]
	for i in tile_main_size_x:
		for j in tile_main_size_y:
			var current_tile_data = tile_main_source.get_tile_data(Vector2i(i,j), 0)
			if(current_tile_data != null):
				var random_value_weight = current_tile_data.get_custom_data("random_weight")
				if(random_value_weight != 0):
					weightsdict[Vector2i(i,j)] = random_value_weight

	for i in ground_tiles.size() :
		var weight = randi() % 1000 + 1

		var j = -1
		var current_weight = 0
		
		while weight >= current_weight and j < weightsdict.size() - 1:
			j = j+1
			current_weight += weightsdict.values()[j]
			
		var tile_atlas = weightsdict.keys()[j]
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

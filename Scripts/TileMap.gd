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
	
func get_tile_custom_bool_value(local_position: Vector2, value_name: String) -> bool:
	#啦啦啦123
	var cell_coords := local_to_map(local_position)
	var tile_data = get_cell_tile_data(cell_coords)
	if tile_data == null : return false # 处理tile为null
	
	var custom_value = tile_data.get_custom_data(value_name)
	if custom_value != null : return custom_value # 有值，返回

	# 如果没有值则返回默认值
	print("sex 4(should be impossible)")
	return false # fallback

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

func _ready() -> void:
	ramdomize_tile_texture()

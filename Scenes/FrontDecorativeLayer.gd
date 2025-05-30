extends TileMapLayer

@onready var tilemap = get_node("/root/Main/Level00/FunctionalLayerGround")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_shadow_to_ground_tiles()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func add_shadow_to_ground_tiles() -> void:
	var shadow_tiles = tilemap.get_used_cells_by_id(2)
	

	for i in shadow_tiles.size() :
		var is_shadowed = tilemap.get_tile_custom_bool_value(shadow_tiles[i], "is_shadowed")
		if is_shadowed: set_cell(shadow_tiles[i], 0, Vector2i(0, 0), 1)
		

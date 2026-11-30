extends State
class_name NextLevel

@onready 
var tile_map_layer: TileMapLayer = $"../../UI/PlayField"

# ----- state methods ----------------------------------------------------------

func enter():
	Main.level += 1
	
	var atlas_y = ((Main.level) % 13)
	print("Atlas Y: ", atlas_y)

	for cell in tile_map_layer.get_used_game_cells():
		var cur_coords = tile_map_layer.get_cell_atlas_coords(cell)
		tile_map_layer.set_cell(cell, 0, Vector2i(cur_coords.x, atlas_y))
		
	transition("Drop")

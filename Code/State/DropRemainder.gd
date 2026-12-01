extends State
class_name DropRemainder

@onready 
var tile_map_layer: TileMapLayer = $"../../UI/PlayField"

# ----- state methods ----------------------------------------------------------

func enter():
	var rows: Array[int] = tile_map_layer.shared_data["completed_rows"]

	for cell in tile_map_layer.get_used_game_cells():
		var cell_new = cell + Vector2i.DOWN
		while tile_map_layer.get_cell_source_id(cell_new) == -1:
			cell_new += Vector2i.DOWN

		cell_new -= Vector2i.DOWN
		
		if cell != cell_new:
			tile_map_layer.set_cell(cell_new, 0, tile_map_layer.get_cell_atlas_coords(cell))
			tile_map_layer.erase_cell(cell)

	GameSignals.lines_update.emit(rows.size())

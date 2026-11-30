extends State

@onready 
var tile_map_layer: TileMapLayer = $"../../TileMapLayer"

# ----- state methods ----------------------------------------------------------

func enter():
	print("COMPLETED_ROWS ENTER")
	var rows := _process_rows(tile_map_layer.get_used_game_cells(),
							  tile_map_layer)
	
	if rows.is_empty():
		transition("Drop", true)
	else:
		tile_map_layer.shared_data["completed_rows"] = rows
		transition("DeleteRows")


# ----- helper methods ---------------------------------------------------------
	
# process the rows of the game grid from the bottom up.  If there
# are no cells in the current row, then processing completes.
func _process_rows(used_cells: Array[Vector2i], tile_map: TileMapLayer) -> Array[int]:
	var rows: Array[int] = []

	for i in range(Main.GAME_Y_MAX, -1, -1):
		var row := used_cells.filter(func(cell: Vector2i) -> bool:
			if cell.y == i:
				return true
			return false
			)
		if row.is_empty():
			break
		elif row.size() == 10:
			print("Row[", i, "] Complete!")
			rows.append(i)
		else:
			print("Row[", i, "] has ", row.size(), " blocks.")
			
	return rows

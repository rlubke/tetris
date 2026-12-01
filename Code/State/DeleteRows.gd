extends State
class_name DeleteRows


@onready 
var tile_map_layer: TileMapLayer = $"../../UI/PlayField"

# ----- state methods ----------------------------------------------------------

func enter():
	var rows: Array[int] = tile_map_layer.shared_data["completed_rows"]
	var latch := CountdownLatch.new(rows.size() * 10)
	for row in rows:
		for i in range(Main.GAME_X_MIN, Main.GAME_X_MAX + 1):
			await tile_map_layer.pop_tile(Vector2i(i, row), latch)

	await latch.wait()

	transition("DropRemainder")

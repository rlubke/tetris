extends State


@onready 
var tile_map_layer: TileMapLayer = $"../../TileMapLayer"

# ----- state methods ----------------------------------------------------------

func enter():
	var rows: Array[int] = tile_map_layer.shared_data["completed_rows"]
	var latch := CountdownLatch.new(rows.size() * 10)
	for row in rows:
		print("Deleting blocks ...")
		for i in range(Main.GAME_X_MIN, Main.GAME_X_MAX + 1):
			print("Deleting block ", Vector2i(i, row))
			await tile_map_layer.pop_tile(Vector2i(i, row), latch)

	await latch.wait()
	transition("DropRemainder")

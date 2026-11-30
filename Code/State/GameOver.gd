extends State
class_name GameOver

@onready 
var tile_map_layer: TileMapLayer = $"../../UI/PlayField"

@onready
var game_over: PanelContainer = $"../../UI/GameOverContainer"

# ----- state methods ----------------------------------------------------------

func enter():
	var fill_tile = Vector2i(6, 9)
	for y in range(Main.GAME_Y_MAX, Main.GAME_Y_MIN - 1, -1):
		for x in range(Main.GAME_X_MIN, Main.GAME_X_MAX + 1):
			tile_map_layer.set_cell(Vector2i(x, y), 0, fill_tile)
			
	game_over.visible = true
	await get_tree().create_timer(3.0).timeout
	transition("Initial")

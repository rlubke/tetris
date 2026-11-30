extends State
class_name NewGame

@onready 
var tile_map_layer: TileMapLayer = $"../../UI/PlayField"

@onready
var game_over: PanelContainer = $"../../UI/GameOverContainer"

@onready
var main_menu: PanelContainer = $"../../UI/MainMenuContainer"


# ----- state methods ----------------------------------------------------------

func enter():
	game_over.visible = false
	main_menu.visible = false
	

	var latch = CountdownLatch.new(21 * 10)
	for y in range(Main.GAME_Y_MAX, Main.GAME_Y_MIN - 1, -1):
		for x in range(Main.GAME_X_MIN, Main.GAME_X_MAX + 1):
			tile_map_layer.pop_tile(Vector2i(x, y), latch)
			
	await latch.wait()
	
	transition("Drop")

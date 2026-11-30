extends State

@onready 
var tile_map_layer: TileMapLayer = $"../../UI/PlayField"

# ----- state methods ----------------------------------------------------------

func enter():
	print("GAME OVER, MAN!  GAME OVER!")

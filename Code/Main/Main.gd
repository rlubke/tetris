extends Node2D
class_name Main

# ----- constants --------------------------------------------------------------

# absolute grid boundaries
const GRID_X_MAX := 11
const GRID_Y_MAX := 21

# inner X boundaries
const GAME_X_MIN := 1
const GAME_X_MAX := 10

# inner Y boundaries
const GAME_Y_MIN := 0
const GAME_Y_MAX := 20

const ATLAS_Y_MAX = 12

static var level := 0

# ----- instance variables -----------------------------------------------------

@onready 
var fsm: FiniteStateMachine = $FiniteStateMachine

@onready 
var tile_map_layer: TileMapLayer = $UI/PlayField

# ----- static funtions --------------------------------------------------------

static func level_to_atlas_y() -> int:
	return level % ATLAS_Y_MAX

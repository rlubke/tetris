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

static var level := 0;

# ----- instance variables -----------------------------------------------------

@onready 
var fsm: FiniteStateMachine = $FiniteStateMachine

@onready 
var tile_map_layer: TileMapLayer = $UI/PlayField

var level_index := 0;


func _ready() -> void:
	fsm.transition("Drop")

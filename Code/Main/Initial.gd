extends State
class_name Initial

@onready
var game_over: PanelContainer = $"../../UI/GameOverContainer"

@onready
var main_menu: PanelContainer = $"../../UI/MainMenuContainer"

# ----- state methods ----------------------------------------------------------

func enter():
	game_over.visible = false
	main_menu.visible = true
	

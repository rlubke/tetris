extends PanelContainer
class_name MainMenuContainer

@onready
var play_button := $MenuVBox/NewGameButton

@onready
var quit_button := $MenuVBox/QuitButton

@onready
var state_machine := $"../../FiniteStateMachine"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play_button.pressed.connect(on_play_pressed)
	quit_button.pressed.connect(on_quit_pressed)


func on_play_pressed():
	state_machine.transition("NewGame")


func on_quit_pressed():
	get_tree().quit()

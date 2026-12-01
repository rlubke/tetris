extends VBoxContainer
class_name ScoreVBox

@onready
var state_machine := $"../../..//FiniteStateMachine"

@onready
var score: Label = $Score

@onready
var level: Label = $Level

@onready
var lines: Label = $Lines

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameSignals.lines_update.connect(on_lines_update)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func on_lines_update(delta: int) -> void:
	var current = int(lines.text)
	current += delta;
	lines.text = str(current)
	
	var cur_score = int(score.text)
	cur_score += delta * 10 * (Main.level + 1);
	score.text = str(cur_score)
	
	if current >= (10 * (Main.level + 1)):
		var current_level = int(level.text)
		current_level += 1;
		level.text = str(current_level)
		state_machine.transition("NextLevel")
	else:
		state_machine.transition("Drop")
		

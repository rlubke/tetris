extends State

# ----- state methods ----------------------------------------------------------

func enter():
	print("LOCK ENTER")
	transition("CompletedRows")
	
func exit():
	print("LOCK_EXIT")
	
func physics_update(delta: float):
	pass

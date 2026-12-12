extends Node
class_name state_machine

var states : Dictionary = {}
@export var initial_state : state_machine
var current_state : state_machine

func _ready():
	for child in get_children():
		if child is state_machine:
			states[child.name.to_lower()] = child
			child.state_transition.connect(change_state)
			
	if initial_state:
		initial_state.enter()
		current_state = initial_state
		
func change_state(src_state : state_machine, new_state_name : String):
	if src_state != current_state:
		print("Invalid change_state trying from: " + src_state.name + "but currently in: " + current_state.name)
		return
		
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		print("new state is empty :3")
		return
		
	if current_state:
		current_state.exit()
		
	new_state.enter()
	
	current_state = new_state
	
func _process(delta):
	if current_state:
		current_state.update(delta)

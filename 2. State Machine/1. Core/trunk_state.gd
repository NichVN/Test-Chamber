class_name trunkState
extends leafState

var children: Dictionary = {}
var current_child: leafState

func add_child(state: leafState):
	state.parent = self
	children[state.name] = state

func change_child(state_name: String, msg := {}):
	if current_child and current_child.name == state_name:
		return
	if not children.has(state_name):
		push_error("State not found: " + state_name )
		return
	
	if current_child:
		current_child.exit()
	
	current_child = children[state_name]
	current_child.enter(msg)

func enter(msg := {}):
	if current_child:
		current_child.enter(msg)

func update(delta):
	if current_child:
		current_child.update(delta)

func physics_update(delta):
	if current_child:
		current_child.physics_update(delta)

func handle_controller(controller):
	if current_child:
		current_child.handle_controller(controller)

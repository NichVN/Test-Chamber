class_name StateMachine
extends RefCounted

# / / / PARALLEL ROOTS / / /
var roots: Dictionary = {}

# / / / CONSTRUCTOR / / /
var owner: CharacterBody3D
func _init(_owner: CharacterBody3D):
	owner = _owner

# / / / ADD ROOTS / / /
func add_root(state: leafState):
	state.machine = self
	roots[state.name] = state
	_propagate_machine(state)

# / / / PROPAGATE CHILDREN / / /
func _propagate_machine(state: leafState):
	if state is trunkState:
		for child in state.children.values():
			child.machine = self
			_propagate_machine(child)

func enter():
	for state in roots.values():
		state.enter()

func update(delta):
	for state in roots.values():
		state.update(delta)

func physics_update(delta):
	for state in roots.values():
		state.physics_update(delta)

func handle_controller(controller):
	for state in roots.values():
		state.handle_controller(controller)

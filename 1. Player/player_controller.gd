class_name PlayerController
extends RefCounted

var owner: CharacterBody3D

func _init(_owner: CharacterBody3D) -> void:
	owner = _owner
	
	for action in Action.values():
		action_pressed[action] = false
		action_just_pressed[action] = false
		action_just_released[action] = false

var move_dir: Vector2 = Vector2.ZERO

enum Action {
	JUMP,
	SPRINT,
	PRIMARY_ATTACK,
	ALTERNATE_ATTACK,
	RELOAD,
	CROUCH
}

var input_map := {
	Action.JUMP: "Move_Jump",
	Action.SPRINT: "Move_Sprint",
	Action.PRIMARY_ATTACK: "Combat_Primary_Attack",
	Action.ALTERNATE_ATTACK: "Combat_Alternate_Attack",
	Action.RELOAD: "Combat_Reload",
	Action.CROUCH: "Move_Crouch"
}

var action_pressed = {}

var action_just_pressed = {}

var action_just_released = {}

func update_input():
	# / / / MOVEMENT / / /
	move_dir = Input.get_vector("Move_Left", "Move_Right", "Move_Forward", "Move_Backward")
	
	
	for action in input_map:
		var input_name = input_map[action]
		
		action_pressed[action] = Input.is_action_pressed(input_name)
		action_just_pressed[action] = Input.is_action_just_pressed(input_name)
		action_just_released[action] = Input.is_action_just_released(input_name)

func pressed(action: Action) -> bool:
	return action_pressed.get(action, false)

func just_pressed(action: Action) -> bool:
	return action_just_pressed.get(action, false)

func just_released(action: Action) -> bool:
	return action_just_released.get(action, false)

func is_moving() -> bool:
	return move_dir.length() > 0.0

func debug():
	var keys = Action.keys()
	print ("- - - PLAYER CONTROLLER - - -")
	for action in Action.values():
		print(
			keys[action],
			"| P:", action_pressed[action],
			"| JP:", action_just_pressed[action],
			"| JR:", action_just_released[action],
			"| Move Dir:", move_dir
		)
	print("- - - - - - - - - - - - - - -")

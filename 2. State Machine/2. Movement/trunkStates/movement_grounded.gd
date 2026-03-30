class_name GroundedState
extends trunkState

var owner: CharacterBody3D

func _init(_owner):
	super("Grounded")
	owner = _owner

func physics_update(delta):
	if not owner.is_on_floor():
		parent.change_child("Airborne")
		return
	
	if owner.player_controller.just_pressed(PlayerController.Action.JUMP):
		parent.change_child("Airborne", {"start_with": "Jump"})
	
	if not owner.player_controller.is_moving():
		change_child("Idle")
	elif owner.player_controller.pressed(PlayerController.Action.SPRINT):
		change_child("Sprint")
	else:
		change_child("Walk")
	
	super.physics_update(delta)

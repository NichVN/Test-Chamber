class_name AirborneState
extends trunkState

var owner: CharacterBody3D

func _init(_owner):
	super("Airborne")
	owner = _owner

func enter(msg := {}):
	if msg.has("start_with"):
		change_child(msg["start_with"])
	else:
		change_child("Fall")

func physics_update(delta):
	if owner.is_on_floor():
		parent.change_child("Grounded")
	
	if owner.velocity.y >= 0:
		change_child("Rise")
	
	if owner.velocity.y <= 0:
		if not owner.player_controller.pressed(PlayerController.Action.CROUCH):
			change_child("Fall")
		else:
			change_child("FastFall")
	
	if owner.player_controller.just_released(PlayerController.Action.JUMP):
		owner.locomotion_controller.release_jump()
	
	owner.locomotion_controller.set_move_input(owner.player_controller.move_dir, false)
	
	super.physics_update(delta)

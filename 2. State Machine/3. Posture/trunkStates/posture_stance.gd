class_name StanceState
extends trunkState

var owner: CharacterBody3D

func _init(_owner):
	super("Stance")
	owner = _owner

func physics_update(delta):
	var crouch = owner.player_controller.pressed(PlayerController.Action.CROUCH)
	var sprint = owner.player_controller.pressed(PlayerController.Action.SPRINT)
	
	if crouch:
		if sprint and owner.locomotion_controller.can_slide():
			change_child("Slide")
		else:
			change_child("Crouch")
	else:
		change_child("Stand")
	
	super.physics_update(delta)

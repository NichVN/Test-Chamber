class_name CombatGunState
extends trunkState

var owner: CharacterBody3D

func _init(_owner):
	super("Gun")
	owner = _owner

func physics_update(delta):
	if owner.player_controller.just_pressed(PlayerController.Action.RELOAD):
		change_child("CombatReload")
	elif owner.player_controller.pressed(PlayerController.Action.PRIMARY_ATTACK):
		change_child("CombatShoot")
	else:
		change_child("CombatIdle")
	
	super.physics_update(delta)

class_name CombatShootState
extends leafState

var owner: CharacterBody3D

func _init(_owner):
	super("CombatShoot")
	owner = _owner

func enter(_msg := {}):
	print("Shoot")

func physics_update(_delta):
	if owner.player_controller.pressed(PlayerController.Action.PRIMARY_ATTACK):
		owner.weapon.fire_mode.trigger_pressed(owner.weapon_controller)
	
	if owner.player_controller.just_pressed(PlayerController.Action.PRIMARY_ATTACK):
		owner.weapon.fire_mode.trigger_just_pressed(owner.weapon_controller)
	
	if owner.player_controller.just_released(PlayerController.Action.PRIMARY_ATTACK):
		owner.weapon.fire_mode.trigger_just_released(owner.weapon_controller)

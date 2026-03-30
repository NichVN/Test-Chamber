class_name CombatReloadState
extends leafState

var owner: CharacterBody3D

func _init(_owner):
	super("CombatReload")
	owner = _owner

func enter(_msg := {}):
	print("Reload")

func physics_update(_delta):
	if owner.player_controller.pressed(PlayerController.Action.RELOAD):
		owner.weapon_controller.reload()

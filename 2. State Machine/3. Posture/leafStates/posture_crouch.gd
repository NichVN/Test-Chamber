class_name CrouchState
extends leafState

var owner: CharacterBody3D

func _init(_owner):
	super("Crouch")
	owner = _owner

func enter(_msg := {}):
	owner.locomotion_controller.set_crouch(true)

func physics_update(_delta):
	pass

func exit():
	owner.locomotion_controller.set_crouch(false)

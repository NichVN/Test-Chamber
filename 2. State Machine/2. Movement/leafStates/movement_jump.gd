class_name JumpState
extends leafState

var owner: CharacterBody3D

func _init(_owner):
	super("Jump")
	owner = _owner

func enter(_msg := {}):
	owner.locomotion_controller.jump()

func physics_update(_delta):
	pass

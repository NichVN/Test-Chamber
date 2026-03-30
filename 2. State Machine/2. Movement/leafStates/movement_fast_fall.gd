class_name FastFallState
extends leafState

var owner: CharacterBody3D

func _init(_owner):
	super("FastFall")
	owner = _owner

func enter(_msg := {}):
	pass

func exit():
	owner.locomotion_controller.set_fast_fall(false)

func physics_update(_delta):
	owner.locomotion_controller.set_fast_fall(true)

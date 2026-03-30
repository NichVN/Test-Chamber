class_name SlideState
extends leafState

var owner: CharacterBody3D

func _init(_owner):
	super("Slide")
	owner = _owner

func enter(_msg := {}):
	var started = owner.locomotion_controller.try_start_sliding()
	
	#if not started:
		#owner.change_child("Crouch")

func physics_update(_delta):
	pass

func exit():
	pass

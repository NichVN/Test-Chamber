class_name StandState
extends leafState

var owner: CharacterBody3D

func _init(_owner):
	super("Stand")
	owner = _owner

func enter(_msg := {}):
	pass

func physics_update(_delta):
	pass

func exit():
	pass

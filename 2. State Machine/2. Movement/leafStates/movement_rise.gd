class_name RiseState
extends leafState

var owner: CharacterBody3D

func _init(_owner):
	super("Rise")
	owner = _owner

func enter(_msg := {}):
	pass

func physics_update(_delta):
	pass

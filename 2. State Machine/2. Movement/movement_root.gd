class_name MovementRoot
extends trunkState

var owner: CharacterBody3D

func _init(_owner):
	super("Movement")
	owner = _owner

class_name PostureRoot
extends trunkState

var owner: CharacterBody3D

func _init(_owner):
	super("Posture")
	owner = _owner

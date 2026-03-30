class_name CombatRoot
extends trunkState

var owner: CharacterBody3D

func _init(_owner):
	super("Combat")
	owner = _owner

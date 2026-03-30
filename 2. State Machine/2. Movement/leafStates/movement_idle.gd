class_name IdleState
extends leafState

var owner: CharacterBody3D

func _init(_owner):
	super("Idle")
	owner = _owner

func enter(_msg := {}):
	owner.locomotion_controller.set_move_input(Vector2.ZERO, false)

func physics_update(_delta):
	owner.locomotion_controller.set_move_input(Vector2.ZERO, false)

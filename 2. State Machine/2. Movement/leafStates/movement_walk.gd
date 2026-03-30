class_name WalkState
extends leafState

var owner: CharacterBody3D

func _init(_owner):
	super("Walk")
	owner = _owner

func enter(_msg := {}):
	owner.locomotion_controller.set_move_input(owner.player_controller.move_dir, false)

func physics_update(_delta):
	owner.locomotion_controller.set_move_input(owner.player_controller.move_dir, false)

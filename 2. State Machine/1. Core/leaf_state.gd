class_name leafState
extends RefCounted

var name: String
var parent: leafState
var machine : StateMachine

func _init(_name: String):
	name = _name

func enter(_msg := {}):
	pass

func exit():
	pass

func update(_delta:float):
	pass

func handle_controller(_controller):
	pass

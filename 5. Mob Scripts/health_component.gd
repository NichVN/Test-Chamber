class_name HealthComponent
extends RefCounted

@export var max_health: float = 10.0
var current_health: float

func _init():
	current_health = max_health

func take_damage(amount: float) -> void:
	current_health -= amount
	print("Player Health: ", current_health)
	
	if current_health <= 0:
		current_health = 0

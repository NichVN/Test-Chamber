class_name BurstFire
extends FireMode

@export var burst_count: int = 3
@export var burst_delay: float = 0.08

func trigger_pressed(controller):
	pass

func trigger_just_pressed(controller):
	controller.start_burst(burst_count, burst_delay)

func trigger_just_released(controller):
	pass

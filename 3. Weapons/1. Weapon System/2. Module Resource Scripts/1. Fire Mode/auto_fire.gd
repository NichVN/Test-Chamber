class_name AutoFire
extends FireMode

func trigger_pressed(controller):
	controller.fire_bullet()

func trigger_just_pressed(_controller):
	pass

func trigger_just_released(_controller):
	pass

class_name StandardMagazine
extends AmmoModule

@export var magazine_size: int = 30
@export var reserve_ammo: int = 120

func initialize(controller: WeaponController):
	controller.ammo_in_mag = magazine_size
	controller.ammo_reserve = reserve_ammo

func consume(controller: WeaponController):
	if controller.ammo_in_mag <= 0:
		return false
	
	controller.ammo_in_mag -= 1
	return true

func reload(controller: WeaponController):
	var needed = magazine_size - controller.ammo_in_mag
	var to_load = min(needed, controller.ammo_reserve)
	
	controller.ammo_in_mag += to_load
	controller.ammo_reserve -= to_load

class_name WeaponController
extends RefCounted

@export var weapon: WeaponResource

var ammo_in_mag: int
var ammo_reserve: int
var fire_cooldown: float = 0.0

var burst_remaining: int = 0
var burst_delay: float = 0.1
var burst_timer: float = 0.0

var weapon_instance: Node3D

var owner: CharacterBody3D
func _init(_owner):
	owner = _owner

func initialize():
	if weapon.fire_mode:
		weapon.fire_mode = weapon.fire_mode.duplicate()
	
	if weapon.ammo_module:
		weapon.ammo_module = weapon.ammo_module.duplicate(true)
		weapon.ammo_module.initialize(self)
	
	if weapon.weapon_scene:
		weapon_instance = weapon.weapon_scene.instantiate()
		owner.weapon_socket.add_child(weapon_instance)
		
		weapon_instance.position = weapon.mesh_offset
		weapon_instance.rotation = weapon.mesh_rotation
		weapon_instance.scale = weapon.mesh_scale

func update(delta):
	fire_cooldown = max(fire_cooldown - delta, 0)
	
	if burst_remaining > 0:
		burst_timer -= delta
		
		if burst_timer <= 0:
			fire_bullet()
			burst_remaining -= 1
			burst_timer = burst_delay

func trigger_pressed():
	weapon.fire_mode.trigger_pressed(self)

func trigger_just_pressed():
	weapon.fire_mode.trigger_just_pressed(self)

func trigger_just_released():
	weapon.fire_mode.trigger_just_released(self)

func start_burst(count, delay):
	burst_remaining = count
	burst_delay = delay
	burst_timer = 0.0

func fire_bullet():
	if fire_cooldown >0:
		return
	
	if not weapon.ammo_module.consume(self):
		print("Empty")
		burst_remaining = 0
		return
	
	if weapon.projectile_type:
		weapon.projectile_type.fire(self)
	
	fire_cooldown = 1.0 / weapon.fire_rate

func reload():
	weapon.ammo_module.reload(self)

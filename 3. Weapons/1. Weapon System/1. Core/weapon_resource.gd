class_name WeaponResource
extends Resource

@export var fire_mode: FireMode
@export var ammo_module: AmmoModule
@export var projectile_type: ProjectileType

@export var fire_rate: float = 5.0

# / / / VISUALS / / /
@export var weapon_scene: PackedScene
@export var mesh_offset: Vector3 = Vector3(0.0, 0.0, 0.0)
@export var mesh_rotation: Vector3 = Vector3.ZERO
@export var mesh_scale: Vector3 = Vector3.ONE

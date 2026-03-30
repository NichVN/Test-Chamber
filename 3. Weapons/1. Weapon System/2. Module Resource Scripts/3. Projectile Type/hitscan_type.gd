class_name HitscanBullet
extends ProjectileType

@export var _range: float = 1000.0
@export var damage: float = 1.0

func fire(controller: WeaponController) -> void:
	var origin = controller.owner.camera.global_transform.origin
	var direction = -controller.owner.camera.global_transform.basis.z
	
	var space_state = controller.owner.get_world_3d().direct_space_state
	
	var query := PhysicsRayQueryParameters3D.create(
		origin,
		origin + direction * _range
	)
	
	query.exclude = [controller.owner]
	
	var result = space_state.intersect_ray(query)
	
	if result:
		var collider = result.collider
		
		if collider.has_method("take_damage"):
			collider.take_damage(damage)
		
		print("Hit: ", collider)

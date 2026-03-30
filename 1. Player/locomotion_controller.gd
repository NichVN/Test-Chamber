class_name LocomotionController
extends RefCounted

var owner: CharacterBody3D

# / / / CONFIG VALUES / / /
@export var walk_speed: float = 10.0
@export var sprint_speed: float = 18.0
@export var ground_acceleration: float = 80.0
@export var ground_deceleration: float = 100.0
@export var air_acceleration: float = 100.0
@export var air_deceleration: float = 10.0
#@export var air_max_speed: float = 5.0

@export var jump_velocity: float = 10.0
@export var jump_release_modifier: float = 0.75
@export var gravity: float = 20.0
@export var fall_multiplier: float = 1.8
@export var fast_fall_multiplier: float = 2.5

@export var crouch_speed: float = 4.0
@export var crouch_height: float = 1.0
@export var stand_height: float = 2.0
@export var crouch_lerp_speed: float = 10.0

@export var slide_start_speed: float = 12.0
@export var slide_deceleration: float = 17.0
@export var slide_steer: float = 1.0
@export var slide_min_speed: float = 4.0

# / / / INTERNAL VALUES / / /
var collider: CollisionShape3D
var velocity: Vector3 = Vector3.ZERO
var move_input: Vector2 = Vector2.ZERO
var jump_requested: bool = false
var sprinting: bool = false
var jump_held: bool = false
var fast_fall: bool = false
var crouching: bool = false
var sliding: bool = false
var slide_direction: Vector3 = Vector3.ZERO

func _init(_owner: CharacterBody3D) -> void:
	owner = _owner
	collider = owner.get_node("Collision")

# / / / CALL FUNCTIONS / / /
func set_move_input(dir: Vector2, is_sprinting: bool=false) -> void:
	move_input = dir
	sprinting = is_sprinting and not crouching

func jump() -> void:
	if owner.is_on_floor():
		velocity.y = jump_velocity
		jump_held = true

func release_jump() -> void:
	jump_held = false
	
	if velocity.y > 0:
		velocity.y *= jump_release_modifier

func set_fast_fall(active: bool) -> void:
	fast_fall = active

func try_start_sliding() -> bool:
	if sliding:
		return false
	if not owner.is_on_floor():
		return false
	
	var horizontal_speed = Vector2(velocity.x, velocity.z).length()
	if horizontal_speed < slide_start_speed:
		return false
	
	sliding = true
	crouching = true
	slide_direction = Vector3(velocity.x, 0, velocity.z).normalized()
	
	return true

func set_crouch(active:bool) -> void:
	if active:
		crouching = true
	else:
		if can_stand():
			crouching = false
			sliding = false

func can_slide() -> bool:
	if sliding:
		return false
	if not owner.is_on_floor():
		return false
	
	var speed = Vector2(velocity.x, velocity.z).length()
	return speed >= slide_start_speed

func can_stand() -> bool:
	var space_state = owner.get_world_3d().direct_space_state
	
	var from = owner.global_transform.origin
	var to = from + Vector3.UP * (stand_height - crouch_height)
	
	var query = PhysicsRayQueryParameters3D.create(from, to)
	query.exclude = [owner]
	
	var result = space_state.intersect_ray(query)
	return result.is_empty()

func move_horizontal_toward(target: Vector3, rate:float) -> void:
	velocity.x = move_toward(velocity.x, target.x, rate)
	velocity.z = move_toward(velocity.z, target.z, rate)

# / / / PHYSICS / / /
func physics_update(delta:float) -> void:
	# - - - Gravity - - -
	if not owner.is_on_floor():
		if velocity.y < 0: # AKA Falling
			var multiplier = fast_fall_multiplier if fast_fall else fall_multiplier
			velocity.y -= gravity * multiplier * delta
		else: # AKA Rising
			velocity.y -= gravity * delta
	elif velocity.y <0:
		velocity.y = 0
	
	# - - - Input to World Direction - - -
	var input_dir = Vector3(move_input.x, 0, move_input.y)
	var world_dir = (owner.transform.basis * input_dir).normalized() if input_dir.length() > 0 else Vector3.ZERO
	
	# - - - Determine Speed - - -
	var target_speed
	if crouching:
		target_speed = crouch_speed
	else:
		target_speed = sprint_speed if sprinting else walk_speed
	var accel = ground_acceleration if owner.is_on_floor() else air_acceleration
	#var max_speed = target_speed if owner.is_on_floor() else air_max_speed # If you want to clamp speed
	
	# - - - Crouching / Sliding - - -
	var shape := collider.shape as CapsuleShape3D
	var target_height = crouch_height if crouching else stand_height
	
	shape.height = lerp(shape.height, target_height, crouch_lerp_speed * delta)
	
	# - - - Sliding - - -
	if sliding:
		var horizontal_velocity = Vector3(velocity.x, 0, velocity.z)
		var speed = horizontal_velocity.length()
		
		if world_dir != Vector3.ZERO:
			var current = horizontal_velocity
			
			var dot = slide_direction.dot(world_dir)
			if dot > 0:
				current += world_dir * slide_steer * delta
			
			speed = current.length()
			slide_direction = current.normalized()
		
		if owner.is_on_floor():
			speed = move_toward(speed, crouch_speed, slide_deceleration * delta)
		
		velocity.x = slide_direction.x * speed
		velocity.z = slide_direction.z * speed
		
		if speed <= slide_min_speed:
			sliding = false
		
		owner.velocity = velocity
		owner.move_and_slide()
		return
	
	# - - - Apply Movement - - -
	if world_dir != Vector3.ZERO:
		move_horizontal_toward(world_dir * target_speed, accel * delta)
	else:
		var decel = ground_deceleration if owner.is_on_floor() else air_deceleration
		move_horizontal_toward(Vector3.ZERO, decel * delta)
	
	
	owner.velocity = velocity
	owner.move_and_slide()

class_name EnemyController
extends CharacterBody3D

@export var speed: float = 5.0
@export var gravity: float = 20.0

@export var health: float = 100.0

@export var attack_range: float = 1.5
@export var attack_damage: float = 2.0
@export var attack_cooldown: float = 1.0

@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D

var player: CharacterBody3D

var can_attack: bool = true

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	navigation_agent_3d.target_desired_distance = 1.2


func _physics_process(delta: float) -> void:	
	var player_position:= Vector3.ZERO
	player_position = player.global_position
	navigation_agent_3d.set_target_position(player_position)
	
	var destination = navigation_agent_3d.get_next_path_position()
	var local_destination = destination - global_position
	var direction = local_destination.normalized()
	
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0
	
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	move_and_slide()
	try_attack()

func try_attack():
	if player == null or not can_attack:
		return
	
	var distance = global_position.distance_to(player.global_position)
	if distance <= attack_range:
		var _health = player.health
		if _health:
			_health.take_damage(attack_damage)
		
		can_attack = false
		await get_tree().create_timer(attack_cooldown).timeout
		can_attack = true

func take_damage(amount):
	health -= amount
	$AnimationPlayer.play("hit_flash")
	if health <= 0:
		die()

func die():
	queue_free()

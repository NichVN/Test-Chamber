class_name Player
extends CharacterBody3D

var player_controller: PlayerController
var locomotion_controller: LocomotionController
var weapon_controller: WeaponController
var fsm: StateMachine

var health: HealthComponent

@onready var camera_pivot: Node3D = $CameraPivot
@onready var camera: CameraController = $CameraPivot/Camera3D
@export var mouse_sensitivity: float  = 0.003
var max_look_angle: float = 80.0
var pitch: float = 0.0

@onready var weapon_socket: Node3D = $CameraPivot/Camera3D/WeaponSocket
@export var weapon: WeaponResource

func _ready() -> void:
	player_controller = PlayerController.new(self)
	locomotion_controller = LocomotionController.new(self)
	weapon_controller = WeaponController.new(self)
	weapon_controller.weapon = weapon
	weapon_controller.initialize()
	fsm = FSMBuilder.build_fsm(self)
	fsm.enter()
	
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	camera_pivot.rotation = Vector3.ZERO
	pitch = 0.0
	
	health = HealthComponent.new()

func _process(delta: float) -> void:
	#player_controller.debug()

	fsm.update(delta)

func _physics_process(delta: float) -> void:
	player_controller.update_input()
	weapon_controller.update(delta)
	fsm.handle_controller(player_controller)
	fsm.physics_update(delta)
	
	locomotion_controller.physics_update(delta)
	


func _unhandled_input(event: InputEvent) -> void:
	# / / / MOUSE CAMERA MOVEMENT / / /
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		var mouse_delta: Vector2 = event.relative * mouse_sensitivity
		
		# - - - Rotate player left & right (yaw) - - -
		rotate_y(-mouse_delta.x)
		
		# - - - Handle player up & down (pitch) - - -
		pitch -= mouse_delta.y
		pitch = clamp(pitch, deg_to_rad(-max_look_angle), deg_to_rad(max_look_angle))
		camera_pivot.rotation = Vector3(pitch, 0.0, 0.0)
	
	if event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	if event.is_action_pressed("ui_accept"):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func apply_damage(amount: float):
	health.take_damage(amount)

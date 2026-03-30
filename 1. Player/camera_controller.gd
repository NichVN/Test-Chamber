extends Camera3D
class_name CameraController

# --- References ---
@export var player: CharacterBody3D

# --- Movement FOV/Pitch settings ---
@export var min_fov: float = 70.0
@export var max_fov: float = 90.0
@export var max_speed: float = 20.0
@export var pitch_jump: float = deg_to_rad(10.0)
@export var pitch_fall: float = deg_to_rad(-15.0)

# --- Camera bob settings ---
@export var bob_strength: float = 0.05
@export var bob_speed: float = 8.0

# --- FSM / external multipliers ---
var fov_multiplier: float = 1.0
var pitch_multiplier: float = 1.0
var yaw_multiplier: float = 1.0
var bob_enabled: bool = true

# --- Recoil offsets ---
var recoil_offset: Vector2 = Vector2.ZERO

# --- Internal ---
var target_fov: float
var target_pitch: float
var target_yaw: float
var bob_timer: float = 0.0

func _ready() -> void:
	target_fov = fov
	target_pitch = rotation.x
	target_yaw = rotation.y

func _process(delta: float) -> void:
	if player == null:
		return

	var velocity: Vector3 = player.velocity
	var speed: float = velocity.length()
	var horizontal_dir: Vector3 = velocity
	horizontal_dir.y = 0.0
	horizontal_dir = horizontal_dir.normalized()
	var vertical_velocity: float = velocity.y
	var is_grounded: bool = player.is_on_floor()

	# --- FOV adjustment ---
	var speed_fov: float = lerp(min_fov, max_fov, clamp(speed / max_speed, 0.0, 1.0))
	target_fov = speed_fov * fov_multiplier
	fov = lerp(fov, target_fov, delta * 5.0)

	# --- Pitch adjustment (jump/fall) ---
	var pitch_target: float = 0.0
	if vertical_velocity > 0.0:
		pitch_target = lerp(0.0, pitch_jump, vertical_velocity / max_speed)
	elif vertical_velocity < 0.0:
		pitch_target = lerp(0.0, pitch_fall, -vertical_velocity / max_speed)
	target_pitch = pitch_target * pitch_multiplier
	rotation.x = lerp(rotation.x, target_pitch + recoil_offset.x, delta * 5.0)

	# --- Camera bob ---
	if bob_enabled and is_grounded and speed > 0.1:
		bob_timer += delta * bob_speed * (speed / max_speed)
		var bob_offset: float = sin(bob_timer * PI * 2.0) * bob_strength
		position.y = float(bob_offset)
	else:
		bob_timer = 0.0
		position.y = lerp(float(position.y), 0.0, delta * 5.0)

	# --- Yaw handled by pivot externally ---
	# Rotate your CameraPivot node with input; this script only handles pitch, FOV, bob, and recoil

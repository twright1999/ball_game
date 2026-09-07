extends RigidBody3D

@export var rolling_force = 400
@export var jump_force = 5
var on_ground = true

@onready var ball_camera: Marker3D = $CameraRig
@onready var floor_detector: RayCast3D = $FloorDetector

func _ready():
	# Ensure the camera does not rotate with the ball
	ball_camera.top_level = true

func _physics_process(delta: float) -> void:
	ball_camera.global_transform.origin = global_transform.origin
	floor_detector.global_position = global_position
		
	check_floor()
	handle_jump()
	handle_movement(delta)

func check_floor():
	floor_detector.force_raycast_update()
	on_ground = floor_detector.is_colliding()

func handle_jump():
	if on_ground and Input.is_action_just_pressed("move_jump"):
		linear_velocity.y += jump_force

func handle_movement(delta: float):
	if Input.is_action_pressed("move_forward"):
		angular_velocity.x -= rolling_force*delta
	if Input.is_action_pressed("move_back"):
		angular_velocity.x += rolling_force*delta
	if Input.is_action_pressed("move_left"):
		angular_velocity.z += rolling_force*delta
	if Input.is_action_pressed("move_right"):
		angular_velocity.z -= rolling_force*delta

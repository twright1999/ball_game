extends RigidBody3D

@export var rolling_force = 400
@export var jump_force = 5
var on_ground = true

func _ready():
	# Ensure the camera does not rotate with the ball
	$CameraRig.top_level = true

func _physics_process(delta: float) -> void:
	$CameraRig.global_transform.origin = global_transform.origin
	$FloorDetector.global_position = global_position
	
	on_ground = $FloorDetector.is_colliding()
	
	if Input.is_action_pressed("move_forward"):
		angular_velocity.x -= rolling_force*delta
	if Input.is_action_pressed("move_back"):
		angular_velocity.x += rolling_force*delta
	if Input.is_action_pressed("move_left"):
		angular_velocity.z += rolling_force*delta
	if Input.is_action_pressed("move_right"):
		angular_velocity.z -= rolling_force*delta
		
	if on_ground and Input.is_action_just_pressed("move_jump"):
		linear_velocity.y += jump_force
	
	

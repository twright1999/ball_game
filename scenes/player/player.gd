extends RigidBody3D

@export var rolling_force = 400

func _physics_process(delta: float) -> void:	
	if Input.is_action_just_pressed("move_forward"):
		angular_velocity.x -= rolling_force*delta
	elif Input.is_action_just_pressed("move_back"):
		angular_velocity.x += rolling_force*delta
	elif Input.is_action_just_pressed("move_left"):
		angular_velocity.z += rolling_force*delta
	elif Input.is_action_just_pressed("move_right"):
		angular_velocity.z -= rolling_force*delta

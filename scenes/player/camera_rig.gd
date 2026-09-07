extends Marker3D

@export var sensitivity = 0.005
@export var min_pitch = -60.0
@export var max_pitch = 10.0

var dragging = false
var yaw = 0.0
var pitch = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		dragging = event.pressed
		
	if event is InputEventMouseMotion and dragging:
		yaw -= event.relative.x * sensitivity
		pitch -= event.relative.y * sensitivity
		pitch = clamp(pitch, deg_to_rad(min_pitch), deg_to_rad(max_pitch))
		
		rotation.y = yaw
		rotation.x = pitch

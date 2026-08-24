class_name PlayerCamera
extends Camera3D

@export var body : Node3D

#@onready var remote_transform_mira: RemoteTransform3D = $Camera/RemoteTransformMira

const SENSITIVITY_BASE_MOUSE := 0.005
const SENSITIVITY_BASE_CONTROLLER := 5.0

var mouse_sensitivity 		:= SENSITIVITY_BASE_MOUSE
var controller_sensitivity 	:= SENSITIVITY_BASE_CONTROLLER

var has_controller : bool = false

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	# set controller
	has_controller = Input.get_connected_joypads().size() > 0
	set_process(has_controller)
	
	make_current()

# Mouse
# -----------------------------------------------------------------------------
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_rotate_camera(event.relative)
	
	if event.is_action_pressed("Menu"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	elif (Input.mouse_mode == Input.MOUSE_MODE_VISIBLE and 
			event is InputEventMouseButton):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

# Controller
# -----------------------------------------------------------------------------
func _process(delta):
	# Get vector from the right analog stick
	var look_input = Input.get_vector("LookLeft", "LookRight", "LookUp", "LookDown")
	# is not zero
	if look_input.length_squared() > 0.1: 
		_rotate_camera(look_input, delta, true)

# Rotations
# -----------------------------------------------------------------------------
func _rotate_camera(look_input: Vector2, delta: float = 1.0, on_contoller: bool = false) -> void:
	var sensitivity : float = controller_sensitivity if on_contoller else mouse_sensitivity
	
	# Rotate horizontally (Y axis)
	var rot_y : float = -look_input.x * sensitivity * delta
	#rotate_y(rot_y)
	body.rotate_y(rot_y)
	# Rotate vertically (X axis)
	rotate_x(-look_input.y * sensitivity * delta)
	rotation.x = clamp(rotation.x, -PI/2, PI/2)

# Sets
# -----------------------------------------------------------------------------
func set_sensitivity(sensi: float) -> void:
	# Controller
	if has_controller:
		controller_sensitivity = SENSITIVITY_BASE_CONTROLLER * sensi
	# Mouse
	else:
		mouse_sensitivity = SENSITIVITY_BASE_MOUSE * sensi

#func set_target_remote_transform_mira(node_path: String) -> void:
	#remote_transform_mira.remote_path = node_path
	#remote_transform_mira.force_update_cache()

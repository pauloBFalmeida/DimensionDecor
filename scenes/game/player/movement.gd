class_name Movement
extends Node

@onready var player: CharacterBody3D = $".."

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

func _physics_process(delta: float) -> void:
	_process_movement(delta)

# Movement
# -----------------------------------------------------------------------------
func _process_movement(delta: float) -> void:
	var velocity := player.velocity
	var is_on_floor: bool = player.is_on_floor()
	
	# Add the gravity.
	if not is_on_floor:
		velocity += player.get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor:
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("Left", "Right", "Forward", "Back")
	var direction := (player.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	player.velocity = velocity
	player.move_and_slide()

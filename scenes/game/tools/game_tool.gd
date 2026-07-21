@abstract
class_name GameTool
extends RigidBody3D

@export var mesh : MeshInstance3D

const drop_rotation_force := 0.04

func _ready() -> void:
	drop()

func grab() -> void:
	freeze = true
	rotation = Vector3.ZERO
	mesh.set_layer_mask_value(13, true)
	mesh.set_layer_mask_value(1,  false)

func drop() -> void:
	# release the use of the tool
	release()
	
	# turn physics back on
	freeze = false
	mesh.set_layer_mask_value(13, false)
	mesh.set_layer_mask_value(1,  true)
	
	#var angle : float = randf_range(-PI/6, PI/6)
	var angle : float = PI/6
	if randi_range(0, 1): angle = -angle
	#rotate_z(angle)
	
	var torque := Vector3.FORWARD.rotated(Vector3.RIGHT, angle)
	torque = torque.normalized() * drop_rotation_force
	
	apply_torque_impulse(torque)

@abstract
func use(item: Item, delta: float, player: Player) -> void

func release() -> void:
	pass

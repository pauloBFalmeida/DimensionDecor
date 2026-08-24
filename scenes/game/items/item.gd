class_name Item
extends RigidBody3D

var collision_shape: CollisionShape3D
## children nodes that arent collision shape
var other_children: Array[Node3D]

var default_collision_pos: Vector3

func _ready() -> void:
	set_collision_layer_value(16, true)
	axis_lock_angular_x = true
	axis_lock_angular_z = true
	
	# -- ReScale related --
	# get the collision shape if has one
	for child in get_children():
		if child is CollisionShape3D:
			collision_shape = child
		else:
			other_children.append(child)
	# save the default value
	default_collision_pos = collision_shape.position

func get_global_center_mass() -> Vector3:
	return collision_shape.global_position

func resize(size: float) -> void:
	var vec_size := Vector3.ONE * size
	# resize collision shape
	collision_shape.position = default_collision_pos * size
	collision_shape.scale = vec_size
	# resize other nodes
	for node in other_children:
		node.scale = vec_size

func get_size() -> float:
	return collision_shape.scale.x

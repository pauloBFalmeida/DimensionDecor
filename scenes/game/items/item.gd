class_name Item
extends RigidBody3D

var collision_shape: CollisionShape3D

func _ready() -> void:
	set_collision_layer_value(16, true)
	# get the collision shape if has one
	for child in get_children():
		if child is CollisionShape3D:
			collision_shape = child
			break

func grab() -> void:
	freeze = true

func drop() -> void:
	freeze = false

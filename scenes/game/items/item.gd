class_name Item
extends RigidBody3D

func _ready() -> void:
	set_collision_layer_value(16, true)

func grab() -> void:
	freeze = true

func drop() -> void:
	freeze = false

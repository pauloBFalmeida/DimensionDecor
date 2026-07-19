class_name GameTool
extends RigidBody3D

func grab() -> void:
	freeze = true
	rotation = Vector3.ZERO

func drop() -> void:
	freeze = false

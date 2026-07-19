extends CharacterBody3D

@onready var camera_3d: Camera3D = $Camera3D

func _ready() -> void:
	camera_3d.current = true

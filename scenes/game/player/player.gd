extends CharacterBody3D

@onready var camera_3d: Camera3D = $Camera3D

@export var grab_point : Node3D

func _ready() -> void:
	camera_3d.current = true

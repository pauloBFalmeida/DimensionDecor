class_name Wall
extends Node3D

@onready var wall_mesh: MeshInstance3D = $"wall/wall(Clone)"

func change_color(color: Color) -> void:
	var mat := wall_mesh.get_active_material(0) as StandardMaterial3D
	mat.albedo_color = color

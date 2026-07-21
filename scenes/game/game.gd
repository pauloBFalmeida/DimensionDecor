extends Node3D

@onready var fridge_large: Item = $FridgeLarge

func _on_button_pressed() -> void:
	SceneChanger.change_scene(SceneChanger.Scene.MAIN_MENU)

var center_mass_sphere : CSGSphere3D

func _create_center_mass() -> void:
	if center_mass_sphere: center_mass_sphere.queue_free()
	
	var center_of_mass_pos := PhysicsServer3D.body_get_direct_state(fridge_large.get_rid()).center_of_mass
	var sphere := CSGSphere3D.new()
	sphere.radius = 0.05
	add_child(sphere)
	sphere.global_position = center_of_mass_pos
	center_mass_sphere = sphere
	#get_tree().create_timer(5.0).timeout.connect(func(): sphere.queue_free() )


func _physics_process(_delta: float) -> void:
	_create_center_mass()

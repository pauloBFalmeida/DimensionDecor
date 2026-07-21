extends Node3D

func _on_button_pressed() -> void:
	SceneChanger.change_scene(SceneChanger.Scene.MAIN_MENU)

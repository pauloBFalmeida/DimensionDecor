extends Control

@export var ready_focus: Control

func _ready() -> void:
	ready_focus.grab_focus()

func _on_button_start_pressed() -> void:
	SceneChanger.change_scene(SceneChanger.Scene.GAME)

func _on_button_quit_pressed() -> void:
	get_tree().quit()

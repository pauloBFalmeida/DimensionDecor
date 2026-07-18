class_name Main
extends Node

@onready var loading_screen: Control = $LoadingScreen

func _ready() -> void:
	loading_screen.hide()
	SceneChanger.main = self
	SceneChanger.curr_scene = $MainMenu

func toggle_loading_screen(show: bool) -> void:
	loading_screen.visible = show

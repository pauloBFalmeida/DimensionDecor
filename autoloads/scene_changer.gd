extends Node

var main : Main :
	set(_main):
		main = _main
		curr_scene = main

var curr_scene : Node

enum Scene {MAIN_MENU, LOBBY, GAME}

const scenes : Dictionary[Scene, String] = {
	Scene.MAIN_MENU: "uid://4p5ajm6syku6",
	Scene.GAME: "uid://dnyrhso4gbhgl",
}


func change_scene(scene : Scene) -> void:
	if not scenes.has(scene): return
	
	# show loading screen while the change happens
	main.toggle_loading_screen(true)
	# free the current scene
	curr_scene.queue_free()
	await get_tree().process_frame
	# start the new scene
	var new_scene : Node = load(scenes[scene]).instantiate()
	add_child(new_scene)
	curr_scene = new_scene
	# wait until the new scene is displayed, and hide the loading
	await get_tree().process_frame
	main.toggle_loading_screen(false)

extends GameTool

func use(item: Item, delta: float, _player: Player) -> void:
	# try to make it stand up
	item.rotation = item.rotation.move_toward(Vector3.UP, delta * 5)

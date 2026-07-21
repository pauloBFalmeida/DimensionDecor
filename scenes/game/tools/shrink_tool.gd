extends GameTool

@export var shrink_per_sec : float = 0.003

func use(item: Item, delta: float, _player: Player) -> void:
	var size = item.scale.x
	size *= move_toward(1.0, 1.0 - shrink_per_sec, delta)
	print(move_toward(1.0, 1.0 - shrink_per_sec, delta))
	# limit
	size = max(size, 0.4)
	item.scale = Vector3.ONE * size

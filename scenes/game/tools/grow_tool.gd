extends GameTool

@export var grow_per_sec : float = 0.003

func use(item: Item, delta: float, _player: Player) -> void:
	var size = item.scale.x
	size *= move_toward(1.0, 1 + grow_per_sec, delta)
	# limit
	size = min(size, 2.0)
	item.scale = Vector3.ONE * size

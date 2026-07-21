extends GameTool

@export var grow_per_sec : float = 0.003
@export var max_size : float = 2.0

func use(item: Item, delta: float, _player: Player) -> void:
	var size = item.get_size()
	size *= move_toward(1.0, 1 + grow_per_sec, delta)
	# limit
	size = min(size, max_size)
	item.resize(size)

extends GameTool

@export var shrink_per_sec : float = 0.003
@export var min_size : float = 0.4

func use(item: Item, delta: float, _player: Player) -> void:
	var size = item.get_size()
	size *= move_toward(1.0, 1.0 - shrink_per_sec, delta)
	# limit
	size = max(size, min_size)
	item.resize(size)

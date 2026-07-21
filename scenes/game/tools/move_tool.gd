extends GameTool

@export var lift_force: float = 150.0

var is_being_carried: bool = false

var carried_obj: Item

var grab_target: Node3D
var grab_center: Node3D

func use(item: Item, _delta: float, player: Player) -> void:
	# not first time interacting  with the object
	if is_being_carried: return
	# if it doesnt have a collisino shape
	if not item.collision_shape: return
	
	carried_obj = item
	is_being_carried = true
	carried_obj.gravity_scale = 0.0
	
	grab_target = Node3D.new()
	grab_center = Node3D.new()
	player.player_camera.add_child(grab_target)
	item.add_child(grab_center)
	
	# the center of the collision shape of the item
	grab_target.global_position = item.collision_shape.global_position
	grab_center.global_position = item.collision_shape.global_position

func release() -> void:
	if not carried_obj: return
	
	is_being_carried = false
	carried_obj.gravity_scale = 1.0
	grab_target.queue_free()
	grab_center.queue_free()
	
	carried_obj = null

func _physics_process(delta):
	if not is_being_carried: return
	
	var direction := grab_target.global_position - grab_center.global_position
	direction = direction * lift_force * delta
	
	carried_obj.apply_central_force(direction)

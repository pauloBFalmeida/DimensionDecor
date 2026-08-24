extends GameTool

## Spring constant (k)
@export var stiffness: float = 100.0
## Spring damping constant
@export var damping: float = 65.0

var is_item_being_carried: bool = false

var carried_item: Item

var grab_target: Node3D
var grab_center: Node3D

func use(item: Item, _delta: float, player: Player) -> void:
	# not first time interacting  with the object
	if is_item_being_carried: return
	# if it doesnt have a collisino shape
	if not item.collision_shape: return
	
	_grab_item(item)
	
	# create the support nodes for movement
	grab_target = Node3D.new()
	grab_center = Node3D.new()
	player.player_camera.add_child(grab_target)
	item.add_child(grab_center)
	
	# the center of the collision shape of the item
	grab_target.global_position = item.get_global_center_mass()
	grab_center.global_position = item.get_global_center_mass()

func release() -> void:
	if not carried_item: return
	
	_drop_item(carried_item)
	
	# clear the support nodes from movement
	grab_target.queue_free()
	grab_center.queue_free()

func _grab_item(item: Item) -> void:
	carried_item = item
	is_item_being_carried = true
	# item properties
	item.gravity_scale = 0.0
	item.axis_lock_angular_y = false
	
func _drop_item(item: Item) -> void:
	carried_item = null
	is_item_being_carried = false
	# item properties
	item.gravity_scale = 1.0
	item.axis_lock_angular_y = true

func _physics_process(_delta):
	if not is_item_being_carried: return
	
	_spring_force(carried_item)

func _spring_force(target: RigidBody3D) -> void:
	var current_pos = grab_center.global_position
	var target_pos  = grab_target.global_position
	
	# Hooke's law for Linear springs
	var distance     = current_pos - target_pos
	var spring_force = -stiffness * distance 
	
	# Damping Force
	var damping_force = -damping * target.linear_velocity
	
	# applying the forces
	var total_force = spring_force + damping_force
	target.apply_central_force(total_force)

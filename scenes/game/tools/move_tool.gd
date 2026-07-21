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
	
	#grab_target.global_position = item.global_position + item.center_of_mass
	#var center_of_mass_pos := PhysicsServer3D.body_get_direct_state(item.get_rid()).center_of_mass
	##center_of_mass_pos = item.transform.basis.get_rotation_quaternion() * item.rotation
	##grab_target.global_position = item.global_position + center_of_mass_pos
	#
	##grab_target.global_position = item.global_position
	#
#
	#grab_target.global_position = center_of_mass_pos
	
	
	
	print("item.global_position ", item.global_position)
	#print("center_of_mass_pos ", center_of_mass_pos)
	
	# debug
	var sphere := CSGSphere3D.new()
	sphere.radius = 0.15
	grab_target.add_child(sphere)
	sphere.position = Vector3.ZERO
	
	# debug
	var sphere2 := CSGSphere3D.new()
	sphere2.radius = 0.05
	grab_center.add_child(sphere2)
	sphere2.position = Vector3.ZERO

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
	print("direction ", direction)
	#direction = direction.normalized() * lift_force * delta
	direction = direction * lift_force * delta
	
	print("direction lenght ", direction.length())
	print("direction normalized ", direction)
	carried_obj.apply_central_force(direction)
	
		## try to make it stand up
		#carried_obj.rotation = carried_obj.rotation.move_toward(Vector3.UP, delta * 5)
		##carried_obj.apply_torque(rot * 5.0)

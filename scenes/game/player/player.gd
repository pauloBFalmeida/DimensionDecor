class_name Player
extends CharacterBody3D

@onready var player_camera: PlayerCamera = $Camera3D

@onready var ray_cast_aim: RayCast3D = $Camera3D/RayCastAim
@export var ray_cast_grab_tool_lenght : float = 2.0
@export var ray_cast_use_tool_lenght : float = 5.0

@onready var remote_transform_holding: RemoteTransform3D = $%RemoteTransformHolding
@onready var drop_point: Node3D = %DropPoint

var curr_holding_tool: GameTool

func _ready() -> void:
	player_camera.current = true

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("Action"):
		_process_action(delta)
	elif Input.is_action_just_released("Action"):
		if curr_holding_tool:
			curr_holding_tool.release()
	
	if Input.is_action_just_pressed("Drop"):
		drop_tool()


func _process_action(delta: float) -> void:
	# ray cast size
	if curr_holding_tool:
		ray_cast_aim.target_position = Vector3.FORWARD * ray_cast_use_tool_lenght
	else:
		ray_cast_aim.target_position = Vector3.FORWARD * ray_cast_grab_tool_lenght
	# find the collision obj
	ray_cast_aim.force_raycast_update()
	if ray_cast_aim.is_colliding():
		var obj := ray_cast_aim.get_collider()
		if obj is GameTool and (not curr_holding_tool):
			grab_tool(obj)
		if obj is Item and curr_holding_tool:
			curr_holding_tool.use(obj, delta, self)
		


func grab_tool(tool: GameTool) -> void:
	# if its already holding, drop that 
	if curr_holding_tool: drop_tool()
	await get_tree().process_frame
	# grab the new tool
	curr_holding_tool = tool
	tool.grab()
	
	remote_transform_holding.remote_path = tool.get_path()
	remote_transform_holding.force_update_transform()

func drop_tool() -> void:
	if not curr_holding_tool: return
	
	remote_transform_holding.remote_path = ""
	remote_transform_holding.force_update_transform()
	
	curr_holding_tool.drop()
	curr_holding_tool.global_position = drop_point.global_position
		
	curr_holding_tool = null

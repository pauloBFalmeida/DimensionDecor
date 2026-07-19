extends CharacterBody3D

@onready var camera_3d: PlayerCamera = $Camera3D

@onready var ray_cast_aim: RayCast3D = $Camera3D/RayCastAim
@export var ray_cast_grab_tool_lenght : float = 2.0
@export var ray_cast_use_tool_lenght : float = 5.0

@onready var remote_transform_holding: RemoteTransform3D = $%RemoteTransformHolding
@onready var drop_point: Node3D = %DropPoint


func _ready() -> void:
	camera_3d.current = true

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("Action"):
		_process_action()
	if Input.is_action_just_pressed("Drop"):
		drop_tool()


func _process_action() -> void:
	ray_cast_aim.target_position = Vector3.FORWARD * ray_cast_grab_tool_lenght
	ray_cast_aim.force_raycast_update()
	if ray_cast_aim.is_colliding():
		var obj := ray_cast_aim.get_collider()
		print(obj)
		if obj is GameTool:
			grab_tool(obj)

var curr_holding_tool: GameTool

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

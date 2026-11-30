@tool
extends Camera2D;
class_name CameraFollowNode2D;


var follow_node: Node2D = null;


func _init() -> void:
	
	physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_OFF;
	position_smoothing_enabled = true;
	
	if ( Engine.is_editor_hint() ):
		return;

func _ready() -> void:
	
	if ( Engine.is_editor_hint() ):
		return;
	
	Radio.camera_focus_node_requested.connect( _on_radio_camera_focus_node_requested, CONNECT_DEFERRED );

func _validate_property( property: Dictionary ) -> void:
	const DISABLED := [
		"physics_interpolation_mode",
		"position_smoothing_enabled"
	];
	
	XVIFuncs.property_disable_by_list( DISABLED, property );

func _process( _delta: float ) -> void:
	if ( process_callback != CAMERA2D_PROCESS_IDLE ):
		return;
	
	_move_logic();

func _physics_process( _delta: float ) -> void:
	if ( process_callback != CAMERA2D_PROCESS_PHYSICS ):
		return;
	
	_move_logic();


func _move_logic() -> void:
	
	if ( not follow_node ):
		return;
	if ( !is_instance_valid( follow_node ) ):
		follow_node = null;
		return;
	
	global_position = follow_node.global_position;


func _on_radio_camera_focus_node_requested( node: Node2D ) -> void:
	follow_node = node;

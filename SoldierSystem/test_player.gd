@tool
extends ObjSoldierCharacter;
class_name ObjTestPlayerSoldier;


func _ready() -> void:
	super();
	
	if ( Engine.is_editor_hint() ):
		return;
	
	await get_tree().create_timer( 0.1 ).timeout;
	Radio.request_camera_focus_on_node( $CameraFocus );

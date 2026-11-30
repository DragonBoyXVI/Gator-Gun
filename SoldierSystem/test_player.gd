@tool
extends ObjSoldierCharacter;
class_name ObjTestPlayerSoldier;


func _ready() -> void:
	super();
	
	if ( Engine.is_editor_hint() ):
		return;
	
	Radio.request_camera_focus_on_node( $CameraFocus );

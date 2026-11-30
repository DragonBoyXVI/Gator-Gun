@tool
extends ObjArena;


func _ready() -> void:
	
	if ( Engine.is_editor_hint() ):
		return;

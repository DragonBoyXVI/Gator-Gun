@tool
extends ObjRoom2D;

@onready var _test_player: ObjTestPlayerSoldier = $TestPlayer;


func _on_lab_area_2d_body_entered( body: Node2D ) -> void:
	if ( body != _test_player ):
		return;
	
	print( "enter lab!" );
	
	var seq := ChangeRoomSequence.new();
	seq.target_room_path = "uid://dxc8xmpw0pskv";
	
	Radio.request_add_sequence( seq );


func _on_field_area_2d_body_entered( body: Node2D ) -> void:
	if ( body != _test_player ):
		return;
	
	print( "enter field!" );
	
	var seq := ChangeRoomSequence.new();
	seq.target_room_path = "uid://dvkfctswjngrp";
	
	Radio.request_add_sequence( seq );

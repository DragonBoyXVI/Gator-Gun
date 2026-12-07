@tool
extends Node;
class_name ClampCameraToTileset;
## A room composition node that sets a cameras limits to be within a defined tileset/
##
## I would recommend giving this your biggest tileset to use as bounds, as it might feel
## odd to the player for their camera to hit a wall.


## The tile map layer this clamps to.
@export var _tile_layer: TileMapLayer:
	set( new ):
		_tile_layer = new;
		update_configuration_warnings();
## The camera this clamps the camera to.
@export var _camera: Camera2D:
	set( new ):
		_camera = new;
		update_configuration_warnings();

## Offsets the rect gotten from the [TileMapLayer].[br]
## These are added to the tileset rect, so please adjust size as needed when changing the position.
@export var _tile_offset: Rect2i;


func _ready() -> void:
	
	if ( Engine.is_editor_hint() ):
		return;
	
	if ( !_tile_layer ):
		push_error( "No tile layer for " + name + "to clamp to." );
		return;
	if ( !_camera ):
		push_error( "No camera for " + name + "to apply a clamp to." );
		return;
	
	if ( !_tile_layer.is_node_ready() ):
		await _tile_layer.ready;
	if ( !_camera.is_node_ready() ):
		await _camera.ready;
	
	_set_camera_limits();
	
	queue_free();

func _get_configuration_warnings() -> PackedStringArray:
	var warnings := PackedStringArray();
	
	if ( not _tile_layer ):
		warnings.append( "This needs a TileMapLayer to get a boundry from!" );
	
	if ( not _camera ):
		warnings.append( "This needs a Camera2D to act on!" );
	
	return warnings;


func _set_camera_limits() -> void:
	
	var tile_rect: Rect2i = _tile_layer.get_used_rect();
	tile_rect.position += _tile_offset.position;
	tile_rect.size += _tile_offset.size;
	
	var tile_size: Vector2 = _tile_layer.tile_set.tile_size;
	
	var top_left_position: Vector2 = _tile_layer.to_global( _tile_layer.map_to_local( tile_rect.position ) - ( tile_size * 0.5 ) );
	var bottom_right_position: Vector2 = _tile_layer.to_global( _tile_layer.map_to_local( tile_rect.position + tile_rect.size ) - ( tile_size * 0.5 ) );
	
	_camera.limit_enabled = true;
	_camera.limit_left = floori( top_left_position.x );
	_camera.limit_top = floori( top_left_position.y );
	_camera.limit_right = ceili( bottom_right_position.x );
	_camera.limit_bottom = ceili( bottom_right_position.y );

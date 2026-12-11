@tool
extends Node;


signal profile_loaded( profile: Profile );
signal game_state_loaded( game_state: GameState );


var current_profile: Profile:
	set( new ):
		
		current_profile = new;
		profile_loaded.emit( new );
var current_game: GameState:
	set( new ):
		
		current_game = new;
		game_state_loaded.emit( new );


func save_data() -> void:
	assert( current_profile );
	
	if ( !DirAccess.dir_exists_absolute( Profile.PROFILES_DIR_PATH ) ):
		DirAccess.make_dir_recursive_absolute( Profile.PROFILES_DIR_PATH );
	var profile_file := FileAccess.open( current_profile.get_name_as_file_absolute(), FileAccess.WRITE );
	profile_file.store_string( XVIFuncs.resource_to_json( current_profile ) );
	profile_file.close();
	
	var profile_dir: String = current_profile.get_name_as_dir_absolute();
	if ( !DirAccess.dir_exists_absolute( profile_dir ) ):
		DirAccess.make_dir_recursive_absolute( profile_dir );
	
	if ( current_game ):
		
		var game_file_path: String = current_profile.get_name_as_dir_absolute() + GameState.FILE_NAME;
		var game_file := FileAccess.open( game_file_path, FileAccess.WRITE );
		game_file.store_string( XVIFuncs.resource_to_json( current_game ) );
		game_file.close();

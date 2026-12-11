@tool
@abstract
extends Object;
class_name ProfileManager;


static var _current_profile: Profile;


func get_current_profile() -> Profile:
	return _current_profile;

func set_current_profile( new_profile: Profile ) -> void:
	
	_current_profile = new_profile;
	Radio.emit_profile_changed( new_profile );


## Deletes the [Profile] from the file system.
static func delete_profile( profile: Profile ) -> void:
	
	DirAccess.remove_absolute( profile.get_name_as_file_absolute() );
	DirAccess.remove_absolute( profile.get_name_as_dir_absolute() );

## Saves a newly created [Profile] to the file system.
static func register_new_profile( profile: Profile ) -> void:
	
	if ( not DirAccess.dir_exists_absolute( Profile.PROFILES_DIR_PATH ) ):
		DirAccess.make_dir_recursive_absolute( Profile.PROFILES_DIR_PATH );
	var file := FileAccess.open( profile.get_name_as_file_absolute(), FileAccess.WRITE );
	file.store_string( XVIFuncs.resource_to_json( profile ) );
	file.close();
	
	DirAccess.make_dir_recursive_absolute( profile.get_name_as_dir_absolute() );

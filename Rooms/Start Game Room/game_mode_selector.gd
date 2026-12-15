extends Control;
class_name ObjGameModeSelector;


signal game_mode_picked( game_mode: GameState.GameMode );


@export var _option_button: OptionButton;
@export var _done_button: Button;
@export var _desc_label: Label;


func _ready() -> void:
	
	if ( Engine.is_editor_hint() ):
		return;
	
	_option_button.item_selected.connect( _on_option_button_item_selected );
	
	_option_button.select( -1 );
	_done_button.disabled = true;
	
	_desc_label.hide();
	
	_done_button.pressed.connect( _on_done_button_pressed );


func _on_option_button_item_selected( index: int ) -> void:
	
	_done_button.disabled = false;
	_desc_label.show();
	
	match index as GameState.GameMode:
		
		GameState.GameMode.STORY:
			_desc_label.text = "KEY_GAME_STORY_DESC";
		
		GameState.GameMode.ENDLESS:
			_desc_label.text = "KEY_GAME_ENDLESS_DESC";
		
		GameState.GameMode.SANDBOX:
			_desc_label.text = "KEY_GAME_SANDBOX_DESC";
		
		_:
			_done_button.disabled = true;
			_desc_label.hide();

func _on_done_button_pressed() -> void:
	
	game_mode_picked.emit( _option_button.selected as GameState.GameMode );

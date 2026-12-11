@tool
extends Resource;
class_name GameState;


const FILE_NAME := "current_game.json";


enum GameMode {
	STORY,
	ENDLESS,
	SANDBOX,
}


@export var game_mode: GameMode = GameMode.STORY;


@export var current_score: int = 0;

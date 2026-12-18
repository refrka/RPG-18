extends Node


signal game_state_changed(new_state: GameState)


enum LaunchMode {

	NORMAL,

	DEBUG

}


enum GameState {

	MAIN_MENU,

	ACTIVE,

}


var game_state: GameState



func change_state(_game_state: GameState) -> void:

	if game_state != _game_state:

		game_state = _game_state

		game_state_changed.emit(game_state)
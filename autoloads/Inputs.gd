extends Node




var input_configs: Array[InputConfig]


var current_input_config: InputConfig

var enabled_actions:= []

var disabled_actions:= []




func _ready() -> void:

	Game.game_state_changed.connect(_on_game_state_changed)





func change_input_config(input_config: InputConfig) -> void:

	if current_input_config != input_config:

		current_input_config = input_config

		enabled_actions.clear()

		disabled_actions.clear()




func enable_action(action: StringName) -> void:

	if enabled_actions.has(action):

		return

	if disabled_actions.has(action):

		disabled_actions.erase(action)

	if not current_input_config.allowed_actions.has(action):

		enabled_actions.append(action)




func disable_action(action: StringName) -> void:

	if disabled_actions.has(action):

		return

	if enabled_actions.has(action):

		enabled_actions.erase(action)

	disabled_actions.append(action)




func is_action_allowed(action: StringName) -> bool:

	if disabled_actions.has(action):

		return false

	if enabled_actions.has(action) or current_input_config.allowed_actions.has(action):

		return true

	return false




func get_allowed_actions() -> Array:

	return enabled_actions + current_input_config.allowed_actions



func _on_game_state_changed(game_state: Game.GameState) -> void:

	for config in input_configs:

		if config.game_state == game_state:

			change_input_config(config)






func _input(event: InputEvent) -> void:

	if event is InputEventKey:

		if get_viewport().gui_get_focus_owner() is LineEdit:

			return

		for action in get_allowed_actions():

			for _event in InputMap.action_get_events(action):

				if _event is InputEventKey and event.physical_keycode == _event.physical_keycode:

					return

		get_viewport().set_input_as_handled()
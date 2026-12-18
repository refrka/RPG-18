extends Node



@export var input_configs: Array[InputConfig]

@export var launch_mode: Game.LaunchMode

@export var launch_scenes: Dictionary[Game.LaunchMode, PackedScene]





func _ready() -> void:

	Inputs.input_configs.assign(input_configs)

	if launch_scenes.has(launch_mode):

		var scene = launch_scenes[launch_mode].instantiate()

		add_child(scene)

	Game.change_state(Game.GameState.ACTIVE)
extends Node


@export var launch_mode: Game.LaunchMode

@export var launch_scenes: Dictionary[Game.LaunchMode, PackedScene]





func _ready() -> void:

	if launch_scenes.has(launch_mode):

		var scene = launch_scenes[launch_mode].instantiate()

		add_child(scene)
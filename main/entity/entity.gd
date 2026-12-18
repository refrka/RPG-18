class_name Entity extends PhysicsBody3D


var component_registry: Dictionary


@export var component_root: Node






var initialized:= false

var active:= false




func _ready() -> void:

	component_registry.clear()

	for component in component_root.get_children():
		
		component_registry[component.get_script()] = component




func initialize() -> bool:

	if initialized:

		return false

	initialized = true

	return true





func activate() -> bool:

	if active:

		return false

	active = true

	return true






func deactivate() -> bool:

	if not active:

		return false

	active = false

	return true
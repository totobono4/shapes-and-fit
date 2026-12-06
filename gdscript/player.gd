extends Node3D

@export var transformer: Node3D
@export var VELOCITY_FACTOR = .0001

var speed

func _process(delta: float) -> void:
	position.z += speed * delta

func _on_input_manager_moved(velocity) -> void:
	transformer.position.x -= velocity.x * VELOCITY_FACTOR
	transformer.position.y -= velocity.y * VELOCITY_FACTOR

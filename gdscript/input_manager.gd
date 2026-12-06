extends Node

signal moved

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		moved.emit(event.velocity)

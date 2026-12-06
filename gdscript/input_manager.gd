extends Node

@export var circle: InputEventAction
@export var square: InputEventAction
@export var triangle: InputEventAction

signal moved
signal circled
signal squared
signal triangled

var last_position = Vector2.ZERO

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	last_position = get_viewport().get_visible_rect().size / 2.

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var new_position = last_position - event.position
		moved.emit(new_position)
		last_position = event.position
	if event.is_pressed():
		if event.is_action(circle.action):
			circled.emit()
		if event.is_action(square.action):
			squared.emit()
		if event.is_action(triangle.action):
			triangled.emit()

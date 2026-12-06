extends Node

@export var circle: InputEventAction
@export var square: InputEventAction
@export var triangle: InputEventAction
@export var rotate_plus: InputEventAction
@export var rotate_minus: InputEventAction

signal moved
signal circled
signal squared
signal triangled
signal rotated

var last_position = Vector2.ZERO
var last_rotation = 0.

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

func _process(_delta: float) -> void:
	rotated.emit(last_rotation)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if last_position == Vector2.ZERO:
			last_position = event.position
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
	
	if event.is_action(rotate_plus.action):
		if event is InputEventJoypadMotion:
			last_rotation = -event.axis_value
		else:
			rotated.emit(1. if event.is_pressed() else 0.)
	if event.is_action(rotate_minus.action):
		if event is InputEventJoypadMotion:
			last_rotation = event.axis_value
		else:
			rotated.emit(-1. if event.is_pressed() else 0.)

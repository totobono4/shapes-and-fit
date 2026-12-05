extends Node3D

var line_point : PackedScene = preload("res://scenes/linepoint.tscn")
@export var player: Node3D

@export var VARIATION_DEGREE = .01
@export var LINE_LENGTH = .3
@export var MAX_POSITION_RADIUS = 1.
@export var SPEED = 4.
@export var LINE_DISTANCE = 5.

var line_progress = 1.
var line_points : Array[Node3D]
var last_position = Vector2.ZERO
var variation = Vector2.ZERO
var next_position = Vector2.ZERO

func _ready() -> void:
	player.speed = SPEED

func _process(_delta: float) -> void:
	while line_progress < player.position.z + LINE_DISTANCE:
		var new_line_point : Node3D = line_point.instantiate()
		new_line_point.position.z = line_progress
		add_child(new_line_point)
		variation += Vector2(
			randf_range(-VARIATION_DEGREE, VARIATION_DEGREE),
			randf_range(-VARIATION_DEGREE, VARIATION_DEGREE)
		).clampf(-VARIATION_DEGREE, VARIATION_DEGREE)
		next_position += variation
		if next_position.length() > MAX_POSITION_RADIUS:
			variation = -variation/2
			next_position += variation*3
		new_line_point.draw(last_position, next_position, LINE_LENGTH)
		last_position = next_position
		line_progress += LINE_LENGTH

extends Node3D

@export var line_point : PackedScene
@export var circle_door_interrior: PackedScene
@export var square_door_interrior: PackedScene
@export var triangle_door_interrior: PackedScene
@export var palm_tree: PackedScene

@export var player: Node3D

@export var palm_tree_1: Node3D
@export var palm_tree_2: Node3D

@export var VARIATION_DEGREE = .01
@export var LINE_LENGTH = .3
@export var MAX_POSITION_RADIUS = 1.
@export var LINE_DISTANCE = 5.

@export var DOORS_INTERSPACE = 10.

@export var PALM_TREE_INTERSPACE = 20.

var line_progress = 1.
var line_points : Array[Node3D]
var last_position = Vector2.ZERO
var variation = Vector2.ZERO
var next_position = Vector2.ZERO
var last_door_position = 0.
var doors_positions : Array

var next_palm_tree = PALM_TREE_INTERSPACE

func _process(_delta: float) -> void:
	if doors_positions and doors_positions[0] and doors_positions[0].get("pos") < player.position.z:
		doors_positions.pop_front().get("door").queue_free()
	
	while line_progress < player.position.z + LINE_DISTANCE:
		if line_progress > next_palm_tree:
			next_palm_tree += PALM_TREE_INTERSPACE
			var new_palm_tree : Node3D = palm_tree.instantiate()
			new_palm_tree.position = palm_tree_1.position
			new_palm_tree.position.z = line_progress
			add_child(new_palm_tree)
			new_palm_tree = palm_tree.instantiate()
			new_palm_tree.position = palm_tree_2.position
			new_palm_tree.position.z = line_progress
			add_child(new_palm_tree)
		if line_progress > last_door_position + DOORS_INTERSPACE:
			var door : Node3D = [circle_door_interrior, square_door_interrior, triangle_door_interrior].get(randi_range(0,2)).instantiate()
			door.position.z = line_progress
			door.position.x = next_position.x
			door.position.y = next_position.y
			door.rotate(Vector3.FORWARD, randi_range(0,36) * 10 * PI / 180.)
			add_child(door)
			last_door_position = line_progress
			player.doors.append(line_progress)
			doors_positions.append({ "pos" = line_progress, "door" = door })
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

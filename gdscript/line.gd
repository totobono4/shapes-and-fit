extends Node3D

var line_point : PackedScene = preload("res://scenes/linepoint.tscn")
@export var player: Node3D

var line_progress = 1
var line_points : Array[Node3D]
var last_position = Vector2.ZERO

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	while line_progress < player.position.z + 10:
		var new_line_point : Node3D = line_point.instantiate()
		new_line_point.position.z = line_progress
		add_child(new_line_point)
		var new_position = Vector2(randf_range(-1.,1.), randf_range(-1.,1.)).normalized()
		new_line_point.draw(last_position,new_position)
		last_position = new_position
		line_progress += 1

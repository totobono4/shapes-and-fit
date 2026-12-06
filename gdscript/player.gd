extends Node3D

@export var transformer: Node3D

@export var circle: Node3D
@export var square: Node3D
@export var triangle: Node3D

@export var circle_collision_shape_3d: CollisionShape3D
@export var square_collision_shape_3d: CollisionShape3D
@export var triangle_collision_shape_3d: CollisionShape3D

@export var door_pass: AudioStreamPlayer
@export var loose: AudioStreamPlayer

@export var SPEED = 4.
@export var VELOCITY_FACTOR = .005
@export var ROTATION_SPEED = 10

var doors : Array
var lost = false
var end = false

func _ready() -> void:
	disable_forms()
	_on_input_manager_circled()

func _process(delta: float) -> void:
	if end:
		return
	
	if lost:
		end = true
		loose.play()
		await get_tree().create_timer(2).timeout 
		get_tree().reload_current_scene()
		return
	
	position.z += SPEED * delta
	if position.z > doors[0]:
		doors.pop_front()
		door_pass.play()

func _on_input_manager_moved(velocity) -> void:
	if end:
		return
	transformer.position.x += velocity.x * VELOCITY_FACTOR
	transformer.position.y += velocity.y * VELOCITY_FACTOR

func _on_input_manager_circled() -> void:
	if end:
		return
	disable_forms()
	circle.visible = true
	circle_collision_shape_3d.disabled = false

func _on_input_manager_squared() -> void:
	if end:
		return
	disable_forms()
	square.visible = true
	square_collision_shape_3d.disabled = false

func _on_input_manager_triangled() -> void:
	if end:
		return
	disable_forms()
	triangle.visible = true
	triangle_collision_shape_3d.disabled = false

func disable_forms():
	circle.visible = false
	square.visible = false
	triangle.visible = false
	circle_collision_shape_3d.disabled = true
	square_collision_shape_3d.disabled = true
	triangle_collision_shape_3d.disabled = true

func _on_input_manager_rotated(rotation) -> void:
	if end:
		return
	transformer.rotate(Vector3.FORWARD, rotation  * PI / 180. * ROTATION_SPEED)

func _on_area_3d_area_entered(area: Area3D) -> void:
	lost = true

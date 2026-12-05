extends Node3D

@export var mesh_instance_3d: MeshInstance3D

func draw(start, end, length):
	var mesh = mesh_instance_3d.mesh
	
	mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLE_STRIP)
	mesh.surface_add_vertex(Vector3(start.x+.1, start.y, 0))
	mesh.surface_add_vertex(Vector3(end.x+.1, end.y, length))
	mesh.surface_add_vertex(Vector3(start.x, start.y+.1, 0))
	mesh.surface_add_vertex(Vector3(end.x, end.y+.1, length))
	mesh.surface_add_vertex(Vector3(start.x-.1, start.y, 0))
	mesh.surface_add_vertex(Vector3(end.x-.1, end.y, length))
	mesh.surface_add_vertex(Vector3(start.x, start.y-.1, 0))
	mesh.surface_add_vertex(Vector3(end.x, end.y-.1, length))
	mesh.surface_add_vertex(Vector3(start.x+.1, start.y, 0))
	mesh.surface_add_vertex(Vector3(end.x+.1, end.y, length))
	mesh.surface_end()

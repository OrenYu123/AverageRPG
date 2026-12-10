
extends StaticBody3D

@export var grid_position: Vector2i
@export var hex_radius: float = 0.5

var is_selected: bool = false

@onready var mesh_instance: MeshInstance3D = $MeshInstance3D
@onready var collision_shape: CollisionShape3D = $CollisionShape3D


func _ready() -> void:
	create_hexagon()


func create_hexagon() -> void:
	# Create the visual mesh
	var hex_mesh = CylinderMesh.new()
	hex_mesh.top_radius = hex_radius
	hex_mesh.bottom_radius = hex_radius
	hex_mesh.height = 0.1
	hex_mesh.radial_segments = 6

	mesh_instance.mesh = hex_mesh
	mesh_instance.rotation.y = PI/6.0
	var material = StandardMaterial3D.new()
	material.albedo_color = Color("#299300")
	mesh_instance.material_override = material
	# Create matching collision geometry
	var points = PackedVector3Array()

	for y in [-0.05, 0.05]:
		for i in range(6):
			var angle = TAU * i / 6.0 + PI / 6.0

			points.append(Vector3(
				cos(angle) * hex_radius,
				y,
				sin(angle) * hex_radius
			))

	var hex_shape = ConvexPolygonShape3D.new()
	hex_shape.points = points

	collision_shape.shape = hex_shape

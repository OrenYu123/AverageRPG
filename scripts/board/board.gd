
extends Node3D

@export var board_radius: int = 4
@export var hex_radius: float = 0.5

const TILE_SCENE = preload("res://scenes/tiles/Tile.tscn")


func _ready() -> void:
	generate_board()


func generate_board() -> void:
	for q in range(-board_radius, board_radius + 1):
		var r_min = max(-board_radius, -q - board_radius)
		var r_max = min(board_radius, -q + board_radius)

		for r in range(r_min, r_max + 1):
			var tile = TILE_SCENE.instantiate() as StaticBody3D

			tile.grid_position = Vector2i(q, r)
			tile.hex_radius = hex_radius

			add_child(tile)

			var x = 1.5 * hex_radius * q
			var z = sqrt(3.0) * hex_radius * (r + q / 2.0)

			tile.position = Vector3(x, 0, z)

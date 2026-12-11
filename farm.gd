extends Node2D

@onready var soil: TileMapLayer = $"../Soil"
@onready var holes: TileMapLayer = $"../Holes"
@onready var player: CharacterBody2D = $"../player"

var target : Vector2i

const dry_wet := {
	Vector2i(0,0):Vector2i(6,0),
	Vector2i(0,1):Vector2i(6,1),
	Vector2i(0,2):Vector2i(6,2),
	Vector2i(1,0):Vector2i(7,0),
	Vector2i(1,1):Vector2i(7,1),
	Vector2i(1,2):Vector2i(7,2),
	Vector2i(2,0):Vector2i(8,0),
	Vector2i(2,1):Vector2i(8,1),
	Vector2i(2,2):Vector2i(8,2),
}

const hole_types := [
	Vector2i(6, 0),
	Vector2i(6, 1),
	Vector2i(6, 2),
	Vector2i(7, 0),
	Vector2i(7, 1),
	Vector2i(7, 2),
	Vector2i(8, 0),
	Vector2i(8, 1),
	Vector2i(8, 2)
]

var soil_state := {}

func _ready() -> void:
	player.position_vector.connect(target_receiver)
	
func target_receiver(target_signal: Vector2i):
	target = target_signal

func hole():
	var cell := holes.local_to_map(holes.to_local(target))
	var cell_soil := soil.local_to_map(holes.to_local(target))
	var source_soil := soil.get_cell_source_id(cell_soil)
	if source_soil == -1:
		return
	else:
		holes.set_cell(cell, 0, hole_types.pick_random())

func water():
	var cell := soil.local_to_map(soil.to_local(target))
	var atlas := soil.get_cell_atlas_coords(cell)
	var source := soil.get_cell_source_id(cell)
	if source == -1:
		return
	else:
		soil.set_cell(cell, source, dry_wet[atlas])

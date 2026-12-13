extends Node2D

@onready var soil: TileMapLayer = $"../Soil"
@onready var holes: TileMapLayer = $"../Holes"
@onready var player: CharacterBody2D = $"../player"
@onready var highlight: TileMapLayer = $"../Highlight"
@onready var hotbar: CanvasLayer = $"../player/Hotbar"
@onready var crops: TileMapLayer = $"../Crops"

var target : Vector2
var last_highlight:= Vector2i(-9999, -9999) # I added any random num
var curr_tool := "none"
var cell_soil : Vector2i
var source_soil : int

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

const growth_crop := [
	Vector2i(3,0), # sprout
	Vector2i(4,0), # young
	Vector2i(5,0), # mature
	Vector2i(6,0), # dead sprout
	Vector2i(7,0), # dead young
	Vector2i(8,0), # dead mature
]

var soil_state := {}

func _ready() -> void:
	player.position_vector.connect(target_receiver)
	hotbar.tool_selc.connect(tool_selection)
	
func target_receiver(target_signal: Vector2i):
	target = target_signal
	highlighter()

func tool_selection(tool_name: String):
	curr_tool = tool_name
	highlighter()

func dictionary_fill(cell: Vector2i, source: int):
	if soil_state.has(cell):
		return
	soil_state[cell] = {
		"source id" : source,
		"watered" : false,
		"dug" : false
	}

func soil_info():
	cell_soil = soil.local_to_map(soil.to_local(target))
	source_soil = soil.get_cell_source_id(cell_soil)
	
func crop():
	soil_info()
	var cell := crops.local_to_map(crops.to_local(target))
	if source_soil == -1 or soil_state.has(cell_soil) == false:
		return
	if soil_state[cell_soil]["watered"] == true and soil_state[cell_soil]["dug"] == true:
		crops.set_cell(cell, 0, growth_crop[2])
	else:
		return
	

func highlighter():
	soil_info()
	var cell := highlight.local_to_map(highlight.to_local(target))
	if source_soil == -1 or curr_tool == "none":
		highlight.erase_cell(last_highlight)
		last_highlight = Vector2i(-9999, -9999)
		return
	if last_highlight == Vector2i(-9999, -9999) or last_highlight == cell:
		highlight.set_cell(cell, 0, Vector2i(6,0))
		last_highlight = cell
	elif last_highlight != cell:
		highlight.erase_cell(last_highlight)
		highlight.set_cell(cell, 0, Vector2i(6,0))
		last_highlight = cell

func hole():
	soil_info()
	var cell := holes.local_to_map(holes.to_local(target))
	if source_soil == -1:
		return
	elif soil_state.has(cell_soil) and soil_state[cell_soil]["dug"] == true:
		return
	else:
		holes.set_cell(cell, 0, hole_types.pick_random())
		dictionary_fill(cell_soil, source_soil)
		soil_state[cell_soil]["dug"] = true
		print(soil_state)

func water():
	soil_info()
	var atlas := soil.get_cell_atlas_coords(cell_soil)
	if source_soil == -1:
		return
	elif dry_wet.has(atlas):
		soil.set_cell(cell_soil, source_soil, dry_wet[atlas])
	dictionary_fill(cell_soil, source_soil)
	soil_state[cell_soil]["watered"] = true
	print(soil_state)

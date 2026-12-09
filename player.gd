extends CharacterBody2D

@onready var ani : AnimatedSprite2D = $AnimatedSprite2D
@onready var poly_r : CollisionPolygon2D = $right
@onready var poly_l : CollisionPolygon2D = $left
@onready var poly_f : CollisionPolygon2D = $front
@onready var poly_l_idle: CollisionPolygon2D = $left_idle
@onready var soil: TileMapLayer = $"../Soil"
@onready var holes: TileMapLayer = $"../Holes"
@onready var hotbar: CanvasLayer = $"../Hotbar"

var can_move := true
var facing := "front"
var moving := false
var action := false
var curr_tool : String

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

const face_dir := {
	"right": Vector2.RIGHT,
	"left": Vector2.LEFT,
	"back": Vector2.UP,
	"front": Vector2.DOWN
}

func _ready() -> void:
	ani.animation_finished.connect(ani_finish)
	hotbar.tool_selc.connect(tool_selection)

func ani_finish():
	if action:
		tool_activate()
		action = false
		can_move = true

func tool_selection(name: String):
	curr_tool = name

func tool_activate():
	if curr_tool == "watering_can":
		water()
	elif curr_tool == "shovel":
		hole()

func hole():
	var target: Vector2 = global_position + face_dir[facing] * holes.tile_set.tile_size.x
	var cell := holes.local_to_map(holes.to_local(target))
	var cell_soil := soil.local_to_map(holes.to_local(target))
	var source_soil := soil.get_cell_source_id(cell_soil)
	if source_soil == -1:
		return
	else:
		holes.set_cell(cell, 0, hole_types.pick_random())

func water():
	var target : Vector2 = global_position + face_dir[facing] * soil.tile_set.tile_size.x
	var cell := soil.local_to_map(soil.to_local(target))
	var atlas := soil.get_cell_atlas_coords(cell)
	var source := soil.get_cell_source_id(cell)
	if source == -1:
		return
	else:
		soil.set_cell(cell, source, dry_wet[atlas])
	
func _physics_process(_delta: float) -> void:
	if can_move == true:
		var inputdir := Input.get_vector("Left", "Right", "Back", "Front")
		var actionin := Input.is_action_just_pressed("Action")
		velocity = inputdir * 200 # speed
		move_and_slide()
		
		if inputdir != Vector2.ZERO:
			moving=true
			direction(inputdir)
			collisions()
			animation()
		else:
			moving=false
			collisions()
			animation()

		if actionin == true:
			action = true
	else:
		moving=false
		collisions()
		animation()

func direction(dir: Vector2):
	if absf(dir.x) >= absf(dir.y):
		if dir.x > 0:
			facing = "right"
		elif dir.x < 0:
			facing = "left"
	elif absf(dir.x) < absf(dir.y):
		if dir.y > 0:
			facing = "front"
		elif dir.y < 0:
			facing = "back"
func animation():
	if action == true:
		if curr_tool == "watering_can":
			if facing == "right":
					ani.play("water_right")
			elif facing == "left":
					ani.play("water_left")
			elif facing == "back":
					ani.play("water_back")
			elif facing == "front":
					ani.play("water_front")
			can_move = false
		elif curr_tool == "shovel":
			if facing == "right":
				ani.play("dig_right")
			elif facing == "left":
				ani.play("dig_left")
			elif facing == "back":
				ani.play("dig_back")
			elif facing == "front":
				ani.play("dig_front")
			can_move = false
		else:
			action = false
	elif action == false:
		if moving == true:
			if facing == "right":
				ani.play("walk_right")
			elif facing == "left":
				ani.play("walk_left")
			elif facing == "back":
				ani.play("walk_back")
			elif facing == "front":
				ani.play("walk_front")
		else:
			if facing == "right":
				ani.play("idle_right")
			elif facing == "left":
				ani.play("idle_left")
			elif facing == "back":
				ani.play("idle_back")
			elif facing == "front":
				ani.play("idle_front")
func collisions():
	poly_l_idle.disabled= true
	poly_r.disabled = true
	poly_l.disabled = true
	poly_f.disabled = true
	if facing == "right":
		poly_r.disabled = false
	elif facing == "left":
		if moving == true:
			poly_l.disabled = false
		elif moving == false:
			poly_l_idle.disabled = false
	else:
		poly_f.disabled = false

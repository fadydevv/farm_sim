extends CharacterBody2D

@onready var ani : AnimatedSprite2D = $AnimatedSprite2D
@onready var poly_r : CollisionPolygon2D = $right
@onready var poly_l : CollisionPolygon2D = $left
@onready var poly_f : CollisionPolygon2D = $front
@onready var poly_l_idle: CollisionPolygon2D = $left_idle
@onready var soil: TileMapLayer = $"../Soil"
@onready var holes: TileMapLayer = $"../Holes"
@onready var hotbar: CanvasLayer = $"Hotbar"
@onready var farm: Node2D = $"../Farm"

signal position_vector(vector: Vector2)

var can_move := true
var facing := "front"
var moving := false
var action := false
var curr_tool := "none"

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

func vector_player():
	var target: Vector2 = global_position + face_dir[facing] * holes.tile_set.tile_size.x * 1.25
	position_vector.emit(target)
	
func tool_selection(tool_name: String):
	curr_tool = tool_name

func tool_activate():
	if curr_tool == "watering_can":
		farm.water()
	elif curr_tool == "shovel":
		farm.hole()
	elif curr_tool == "I3":
		farm.crop()
	else:
		return
	
func _physics_process(_delta: float) -> void:
	if can_move == true:
		vector_player()
		var inputdir := Input.get_vector("Left", "Right", "Back", "Front")
		var actionin := Input.is_action_just_pressed("Action")
		velocity = inputdir * 100 # speed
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
		elif curr_tool != "none":
			ani_finish()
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

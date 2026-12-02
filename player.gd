extends CharacterBody2D
@onready var ani : AnimatedSprite2D = $AnimatedSprite2D
@onready var poly_r : CollisionPolygon2D = $right
@onready var poly_l : CollisionPolygon2D = $left
@onready var poly_f : CollisionPolygon2D = $front

var facing: String = "front"

func _physics_process(_delta: float) -> void:
	var input := Input.get_vector("Left", "Right", "Back", "Front")
	velocity = input * 100 #speed
	move_and_slide()
	
	if input != Vector2.ZERO:
		direction(input)
		collisions()
		animation(true)
	else:
		collisions()
		animation(false)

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
func animation(moving: bool):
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
	if facing == "right":
		poly_r.disabled = false
		poly_l.disabled = true
		poly_f.disabled = true
	elif facing == "left":
		poly_r.disabled = true
		poly_l.disabled = false
		poly_f.disabled = true
	else:
		poly_r.disabled = true
		poly_l.disabled = true
		poly_f.disabled = false

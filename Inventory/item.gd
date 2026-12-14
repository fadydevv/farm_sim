extends Node2D

func _ready() -> void:
	if randi() % 2 == 0:
		$TextureRect.texture = load("res://Inventory/Item_Icons/Watering Can.png")
	else:
		$TextureRect.texture = load("res://Inventory/Item_Icons/Shovel.png")

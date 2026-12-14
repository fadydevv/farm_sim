extends Node2D

var item_name: String
var item_quantity: int
var tool_scale := Vector2(1, 1)
var tool_offset := Vector2(6, 5)

func _ready() -> void:
	var rand := randi() % 4
	if rand == 0:
		item_name = "Watering Can"
	elif rand == 1:
		item_name = "Shovel"
	elif rand == 2:
		item_name = "Tomato"
	else:
		item_name = "Tomato Seeds"
	
	$TextureRect.texture = load("res://Inventory/Item_Icons/" + item_name + ".png")
	if jsondata.item_data[item_name]["ItemCategory"] == "Tool":
		$TextureRect.scale = tool_scale
		$TextureRect.position += tool_offset
	var stack_size = int(jsondata.item_data[item_name]["StackSize"])
	item_quantity = randi() % stack_size + 1
	
	if stack_size == 1:
		$Label.visible = false
	else:
		$Label.text = str(item_quantity)

func add_item_quant(amnt_add):
	item_quantity += amnt_add
	$Label.text = str(item_quantity)
	
func dec_item_quant(amnt_dec):
	item_quantity -= amnt_dec
	$Label.text = str(item_quantity)

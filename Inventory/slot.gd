extends Panel

var default_tx = preload("res://Farm Life/Farm Life/UI/Item Slot_Mod.png")
var empty_tx = preload("res://Farm Life/Farm Life/UI/Empty Item Slot_Mod.png")
var item_class = preload("res://Inventory/item.tscn")
var item : Node2D

var default_syl: StyleBoxTexture
var empty_syl: StyleBoxTexture
var item_vector := Vector2(14, 18)

func _ready() -> void:
	default_syl = StyleBoxTexture.new()
	empty_syl = StyleBoxTexture.new()
	default_syl.texture = default_tx
	empty_syl.texture = empty_tx
	if randi() % 2 == 0:
		item = item_class.instantiate()
		add_child(item)
		item.position = item_vector
	refresh_syl()
	
func refresh_syl():
	if item == null:
		set("theme_override_styles/panel", empty_syl) 
	else:
		set("theme_override_styles/panel", default_syl)

func pickslot():
	remove_child(item)
	var inventory_node = find_parent("Inventory")
	inventory_node.add_child(item)
	item = null
	refresh_syl()

func putslot(new_item):
	item = new_item
	item.position = item_vector
	var inventory_node = find_parent("Inventory")
	inventory_node.remove_child(item)
	add_child(item)
	refresh_syl()
	

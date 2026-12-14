extends Node2D

@onready var inventory_slots = $GridContainer
const slotclass = preload("res://Inventory/slot.gd")
var holding_item = null

func _ready() -> void:
	for invslt in inventory_slots.get_children():
		invslt.gui_input.connect(func(event: InputEvent): slot_input(event, invslt))

func  slot_input(event: InputEvent, slot: slotclass):
	if event.is_action_pressed("Click"):
		# not holding item
		if holding_item != null:
			# no item in slot
			if slot.item == null:
				slot.putslot(holding_item)
				# mouse not holding item
				holding_item = null
			else:
				# puts the item in the slot in a variable temporarily
				var temp_item = slot.item
				slot.pickslot()
				temp_item.global_position = event.global_position
				slot.putslot(holding_item)
				holding_item = temp_item
		# If the slot has an item
		elif slot.item:
			holding_item = slot.item
			slot.pickslot()
			# Lets the item follow the mouse
			holding_item.global_position = get_global_mouse_position()

func _input(_event: InputEvent) -> void:
	if holding_item:
		holding_item.global_position = get_global_mouse_position()

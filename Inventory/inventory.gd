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
				# if the item in the slot is not the item held
				if slot.item.item_name != holding_item.item_name:
				# puts the item in the slot in a variable temporarily
					var temp_item = slot.item
					slot.pickslot()
					temp_item.global_position = event.global_position
					slot.putslot(holding_item)
					holding_item = temp_item
				else:
					var stack_size = int(jsondata.item_data[slot.item.item_name]["StackSize"])
					# Finds difference between the num of items in the slot and max items
					var diff = stack_size - slot.item.item_quantity
					if diff > 0:
						# if the items helf can fit into the slot
						if diff >= holding_item.item_quantity:
							slot.item.add_item_quant(holding_item.item_quantity)
							#delets the item held
							holding_item.queue_free()
							holding_item = null
						else:
							slot.item.add_item_quant(diff)
							holding_item.dec_item_quant(diff)
		# If the slot has an item
		elif slot.item:
			holding_item = slot.item
			slot.pickslot()
			# Lets the item follow the mouse
			holding_item.global_position = get_global_mouse_position()

func _input(_event: InputEvent) -> void:
	if holding_item:
		holding_item.global_position = get_global_mouse_position()

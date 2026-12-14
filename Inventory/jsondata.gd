extends Node

var item_data: Dictionary

func _ready() -> void:
	item_data = loaddata("res://Inventory/Data/DataJSON.json")

func loaddata(filepath):
	var file_data = FileAccess.open(filepath, FileAccess.READ)
	var json_data = JSON.new()
	json_data.parse(file_data.get_as_text())
	file_data.close()
	return json_data.get_data()

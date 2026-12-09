extends CanvasLayer

@onready var bar1 : PanelContainer = $HBoxContainer/Bar1
@onready var bar2 : PanelContainer = $HBoxContainer/Bar2

signal tool_selc(name: String)
const tools := ["none", "watering_can", "shovel"]

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("hb_1"):
		bar2.modulate.a = 0.5
		bar1.modulate.a = 1
		tool_selc.emit(tools[1])
	elif event.is_action_pressed("hb_2"):
		bar1.modulate.a = 0.5
		bar2.modulate.a = 1
		tool_selc.emit(tools[2])

extends CanvasLayer

@onready var bar1 : PanelContainer = $HBoxContainer/Bar1
@onready var bar2 : PanelContainer = $HBoxContainer/Bar2
@onready var bar3 : PanelContainer = $HBoxContainer/Bar3
@onready var but1 : Button = $HBoxContainer/Bar1/B1
@onready var but2 : Button = $HBoxContainer/Bar2/B2
@onready var but3 : Button = $HBoxContainer/Bar3/B3 

signal tool_selc(name: String)
const tools := ["none", "watering_can", "shovel", "I3"]
var curr_tool := "none"

func _ready() -> void:
	but1.pressed.connect(func(): result("but1"))
	but2.pressed.connect(func(): result("but2"))
	but3.pressed.connect(func(): result("but3"))

func result(input: String):
	if input == "but1" or input == "key1":
		if curr_tool == tools[1]:
			deselect()
		else:
			bar2.modulate.a = 0.5
			bar1.modulate.a = 1
			bar3.modulate.a = 0.5
			tool_selc.emit(tools[1])
			curr_tool = tools[1]
	elif input == "but2" or input == "key2":
		if curr_tool == tools[2]:
			deselect()
		else:
			bar1.modulate.a = 0.5
			bar2.modulate.a = 1
			bar3.modulate.a = 0.5
			tool_selc.emit(tools[2])
			curr_tool = tools[2]
	elif input == "but3" or input == "key3":
		if curr_tool == tools[3]:
			deselect()
		else:
			bar1.modulate.a = 0.5
			bar2.modulate.a = 0.5
			bar3.modulate.a = 1
			tool_selc.emit(tools[3])
			curr_tool = tools[3]

func deselect():
	bar1.modulate.a = 1
	bar2.modulate.a = 1
	bar3.modulate.a = 1
	tool_selc.emit(tools[0])
	curr_tool = tools[0]

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("hb_1"):
		result("key1")
	elif event.is_action_pressed("hb_2"):
		result("key2")
	elif event.is_action_pressed("hb_3"):
		result("key3")

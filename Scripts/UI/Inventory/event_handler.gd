extends Node

@onready var prev_button: Button = $"../VBoxContainer/HBoxContainer/PrevButton"
@onready var next_button: Button = $"../VBoxContainer/HBoxContainer/NextButton"
@onready var equip_button: Button = $"../VBoxContainer/HBoxContainer2/EquipButton"

@onready var ui_handler: Node = $"../UIHandler"

func _ready() -> void:
	prev_button.connect("pressed", _on_prev_button_pressed)
	next_button.connect("pressed", _on_next_button_pressed)
	equip_button.connect("pressed", _on_equip_button_pressed)

func _on_prev_button_pressed():
	ui_handler.prev_item()

func _on_next_button_pressed():
	ui_handler.next_item()

func _on_equip_button_pressed():
	ui_handler.equip_item()

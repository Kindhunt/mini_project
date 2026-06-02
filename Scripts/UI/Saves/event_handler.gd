extends Node

@onready var ui_handler: Node = $"../UIHandler"

func _on_back_button_pressed() -> void:
	ui_handler.back()

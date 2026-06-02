extends Node

@onready var ui_handler: Node = $"../UIHandler"

@onready var continue_button: Button = $"../VBoxContainer/ContinueButton"
@onready var saves_button: Button = $"../VBoxContainer/SavesButton"
@onready var settings_button: Button = $"../VBoxContainer/SettingsButton"
@onready var exit_button: Button = $"../VBoxContainer/ExitButton"

func _ready() -> void:
	continue_button.connect("pressed", _on_continue_button_pressed)
	saves_button.connect("pressed", _on_saves_button_pressed)
	settings_button.connect("pressed", _on_settings_button_pressed)
	exit_button.connect("pressed", _on_exit_button_pressed)

func _on_continue_button_pressed() -> void:
	ui_handler.continue_game()

func _on_saves_button_pressed() -> void:
	ui_handler.show_saves()

func _on_settings_button_pressed() -> void:
	ui_handler.show_settings()

func _on_exit_button_pressed() -> void:
	ui_handler.quit()

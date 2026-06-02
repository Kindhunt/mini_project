extends Node

func continue_game():
	GlobalSignals.close_menu.emit()

func show_saves():
	GlobalSignals.open_saves.emit()

func show_settings():
	GlobalSignals.open_settings.emit()

func quit():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/UI/main_menu.tscn")

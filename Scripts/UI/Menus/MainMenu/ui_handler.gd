extends Node

func start():
	get_tree().change_scene_to_file("res://Scenes/root.tscn")

func show_saves():
	GlobalSignals.open_saves.emit()

func show_settings():
	GlobalSignals.open_settings.emit()

func quit():
	get_tree().quit()

extends Node

func back() -> void:
	GlobalSignals.close_settings.emit()

func apply_settings() -> void:
	GlobalSignals.apply_settings.emit()

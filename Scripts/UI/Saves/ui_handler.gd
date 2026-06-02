extends Node

func back():
	GlobalSignals.close_saves.emit()

extends Control

@onready var v_box_container: VBoxContainer = $VBoxContainer
@onready var settings: Control = $Settings
@onready var saves: Control = $Saves

func _ready() -> void:
	GlobalSignals.open_settings.connect(_on_settings_open)
	GlobalSignals.open_saves.connect(_on_saves_open)
	GlobalSignals.close_settings.connect(_on_settings_close)
	GlobalSignals.close_saves.connect(_on_saves_close)
	GlobalSignals.apply_settings.connect(_on_settings_apply)
	GlobalSignals.open_menu.connect(_on_menu_open)
	
func _on_saves_open():
	v_box_container.hide()
	saves.show()

func _on_saves_close():
	v_box_container.show()
	saves.hide()

func _on_settings_open():
	v_box_container.hide()
	settings.show()

func _on_settings_close():
	v_box_container.show()
	settings.hide()

func _on_settings_apply():
	v_box_container.show()
	settings.hide()

func _on_menu_open():
	v_box_container.show()
	settings.hide()
	saves.hide()

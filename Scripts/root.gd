extends Node3D

@onready var in_game_menu: Control = $InGameMenu

var last_mouse_mode = Input.MouseMode.MOUSE_MODE_CAPTURED
var is_menu = false

func _ready() -> void:
	Input.mouse_mode = Input.MouseMode.MOUSE_MODE_CAPTURED
	
	GlobalSignals.close_menu.connect(_on_menu_close)
	GlobalSignals.open_menu.connect(_on_menu_open)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("esc"):
		if is_menu:
			GlobalSignals.close_menu.emit()
		else:
			GlobalSignals.open_menu.emit()
		is_menu = !is_menu

func _on_menu_close():
	Input.mouse_mode = last_mouse_mode
	get_tree().call_group("PlayerGUI", "show")
	get_tree().paused = false
	in_game_menu.hide()

func _on_menu_open():
	last_mouse_mode = Input.mouse_mode
	Input.mouse_mode = Input.MouseMode.MOUSE_MODE_VISIBLE
	get_tree().call_group("PlayerGUI", "hide")
	get_tree().paused = true
	in_game_menu.show()

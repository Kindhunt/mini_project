extends Handler

@onready var player: CharacterBody3D = $"../.."
@onready var inventory_ui: Control = $"../../Control/InventoryUI"
@onready var label: Label = $"../../Control/Label"

@onready var vision_handler: Node = $"../VisionHandler"
# @onready var action_performer_handler: Node = $"../ActionPerformerHandler"
@onready var interaction_handler: Node = $"../InteractionHandler"

var is_opened: bool = false

func _ready() -> void:
	GlobalSignals.open_inventory.connect(_on_inventory_open)
	GlobalSignals.close_inventory.connect(_on_inventory_close)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("inventory"):
		if is_opened:
			GlobalSignals.close_inventory.emit()
		else:
			GlobalSignals.open_inventory.emit()
		is_opened = !is_opened

func _on_inventory_open():
	Input.mouse_mode = Input.MouseMode.MOUSE_MODE_VISIBLE
	
	vision_handler.is_enabled = false
	interaction_handler.is_enabled = false
	
	inventory_ui.show()
	label.hide()

func _on_inventory_close():
	Input.mouse_mode = Input.MouseMode.MOUSE_MODE_CAPTURED
	
	vision_handler.is_enabled = true
	interaction_handler.is_enabled = true
	
	inventory_ui.hide()
	

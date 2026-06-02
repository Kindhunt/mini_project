extends Node3D

@export var global_position_value: Vector3
@export var rotation_step: float = 0.01

@onready var item_holder: Node3D = $ItemHolder

func _ready() -> void:
	GlobalSignals.open_inventory.connect(_reset_rotation)
	GlobalSignals.next_inventory_item.connect(_reset_rotation)
	GlobalSignals.prev_inventory_item.connect(_reset_rotation)
	
	global_position = global_position_value

func _process(_delta: float) -> void:
	item_holder.rotation.y += rotation_step

func _reset_rotation():
	item_holder.rotation.y = 0

extends Control

@export var hand_scale: Vector3 = Vector3(0.4, 0.4, 0.4)

@onready var player: CharacterBody3D = $"../.."
@onready var hand: Node3D = $"../../Camera/Hand"
@onready var item_holder: Node3D = $VBoxContainer/HBoxContainer/Panel/SubViewportContainer/SubViewport/SubViewportScene/ItemHolder

@onready var label: Label = $VBoxContainer/Panel/VBoxContainer/Label
@onready var rich_text_label: RichTextLabel = $VBoxContainer/Panel/VBoxContainer/RichTextLabel

func _ready() -> void:
	GlobalSignals.open_inventory.connect(_on_inventory_open)
	GlobalSignals.next_inventory_item.connect(_on_next_inventory_item)
	GlobalSignals.prev_inventory_item.connect(_on_prev_inventory_item)
	GlobalSignals.equip_inventory_item.connect(_on_equip_inventory_item)
	GlobalSignals.unequip_hand_item.connect(_on_unequip_inventory_item)

func _on_prev_inventory_item() -> void:
	var current_item: Interactable = player.inventory.prev_item()
	_update_item(current_item)
	_update_text(current_item)

func _on_next_inventory_item() -> void:
	var current_item: Interactable = player.inventory.next_item()
	_update_item(current_item)
	_update_text(current_item)

func _on_inventory_open() -> void:
	var current_item: Interactable = player.inventory.get_current_item()
	_update_item(current_item)
	_update_text(current_item)
	
func _on_equip_inventory_item() -> void:
	var current_item: Interactable = player.inventory.get_current_item()
	_remove_item()
	
	# current_item.is_interactable = false
	current_item.scale = hand_scale
	current_item.get_node("CollisionShape3D").disabled = true
	current_item.set_deferred("freeze", true)
	
	hand.add_child(current_item)
	GlobalSignals.equip_hand_item.emit(current_item)

func _on_unequip_inventory_item() -> void:
	
	_remove_item()

func _update_item(current_item: Interactable) -> void:
	if not current_item:
		return
	
	for child in item_holder.get_children():
		child.queue_free()

	var mesh = current_item.get_node("MeshInstance3D").duplicate()
	item_holder.add_child(mesh)

func _remove_item():
	for child in hand.get_children():
		hand.remove_child(child)

func _update_text(current_item: Interactable) -> void:
	if not current_item:
		return
	label.text = current_item.item_data.title
	rich_text_label.text = current_item.item_data.description

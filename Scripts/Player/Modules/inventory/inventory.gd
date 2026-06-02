extends Node

var current_item: Interactable = null
var current_idx: int = 0
var inventory_container: Array[Interactable] = []

func append_item(item: Interactable) -> void:
	inventory_container.append(item)
	item.position = Vector3.ZERO
	if not current_item:
		current_item = item

func remove_item(item: Interactable) -> void:
	var was_current = (item == current_item)
	inventory_container.erase(item)

	if inventory_container.is_empty():
		current_item = null
		current_idx = 0
	elif was_current:
		current_idx = clamp(current_idx, 0, inventory_container.size() - 1)
		current_item = inventory_container[current_idx]
	
func next_item() -> Interactable:
	if inventory_container.is_empty():
		return null
	
	if current_item != null:
		current_idx = (current_idx + 1) % inventory_container.size()
		current_item = inventory_container.get(current_idx)
	return current_item

func prev_item() -> Interactable:
	if inventory_container.is_empty():
		return null
	
	if current_item != null:
		current_idx = (inventory_container.size() + (current_idx - 1)) % inventory_container.size()
		current_item = inventory_container.get(current_idx)
	return current_item

func get_current_item() -> Interactable:
	return current_item

extends Node


func prev_item() -> void:
	GlobalSignals.prev_inventory_item.emit()

func next_item() -> void:
	GlobalSignals.next_inventory_item.emit()

func equip_item() -> void:
	GlobalSignals.equip_inventory_item.emit()
	
#func use_item():
#	pass

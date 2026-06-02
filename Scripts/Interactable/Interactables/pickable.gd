extends Interactable
class_name Pickable

func pickup(instigator: Entity):
	var copy = duplicate()
	instigator.inventory.append_item(copy)
	queue_free()

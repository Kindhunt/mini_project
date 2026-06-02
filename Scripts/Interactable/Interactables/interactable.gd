extends CollisionObject3D
class_name Interactable

@export var item_data: ItemData

@onready var interaction_property: InteractionProperty = $InteractionProperty

func handle_interaction(request: InteractionRequest):
	if interaction_property:
		interaction_property.try_execute(request)

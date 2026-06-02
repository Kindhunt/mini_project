extends ConditionResource
class_name IsRequirableCondition

@export var requirable_item: String

func is_met(request: InteractionRequest) -> bool:
	if not request.held_item:
		return false
	return request.held_item.item_data.item_id == requirable_item\
	and request.held_item != null

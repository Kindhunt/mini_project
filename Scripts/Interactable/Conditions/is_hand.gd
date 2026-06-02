extends ConditionResource
class_name IsHandCondition

func is_met(request: InteractionRequest) -> bool:
	return request.held_item != null

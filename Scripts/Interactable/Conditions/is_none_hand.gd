extends ConditionResource
class_name IsNoneHandCondition

func is_met(request: InteractionRequest) -> bool:
	return request.held_item == null

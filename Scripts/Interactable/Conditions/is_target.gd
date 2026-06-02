extends ConditionResource
class_name IsTargetCondition

func is_met(request: InteractionRequest) -> bool:
	return request.target != null

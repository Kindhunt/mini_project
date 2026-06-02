extends ConditionResource
class_name IsNoneTargetCondition

func is_met(request: InteractionRequest) -> bool:
	return request.target == null

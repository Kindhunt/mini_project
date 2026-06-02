extends ConditionResource
class_name IsDoorLockedCondition

func is_met(request: InteractionRequest) -> bool:
	if request.target is not Door:
		return false
	return request.target.is_door_locked()

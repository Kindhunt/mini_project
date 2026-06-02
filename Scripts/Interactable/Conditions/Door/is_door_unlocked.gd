extends ConditionResource
class_name IsDoorUnlockedCondition

func is_met(request: InteractionRequest) -> bool:
	if request.target is not Door:
		return false
	return not request.target.is_door_locked()

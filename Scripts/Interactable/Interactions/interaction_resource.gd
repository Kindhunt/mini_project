extends Resource
class_name InteractionResource

@export var conditions: Array[ConditionResource]
@export var effects: Array[EffectResource]

func try_execute(request: InteractionRequest) -> bool: 
	for condition in conditions:
		if not condition.is_met(request):
			return false
	
	for effect in effects:
		effect.apply(request)
	
	return true
	

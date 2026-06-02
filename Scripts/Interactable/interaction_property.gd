extends Node
class_name InteractionProperty

@export var interactions: Array[InteractionResource]

func try_execute(request: InteractionRequest) -> bool:
	for interaction in interactions:
		if interaction.try_execute(request):
			return true
	return false

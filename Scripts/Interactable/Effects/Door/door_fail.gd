extends EffectResource
class_name DoorFailEffect

func apply(request: InteractionRequest) -> void:
	if request.target is Door:
		request.target.fail()

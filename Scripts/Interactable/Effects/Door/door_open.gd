extends EffectResource
class_name DoorOpenEffect

func apply(request: InteractionRequest) -> void:
	if request.target is Door:
		request.target.open()

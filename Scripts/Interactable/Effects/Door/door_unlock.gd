extends EffectResource
class_name DoorUnlockEffect

func apply(request: InteractionRequest) -> void:
	if request.target is Door:
		request.target.unlock()

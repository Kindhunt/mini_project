extends EffectResource
class_name PickupEffect

func apply(request: InteractionRequest) -> void:
	if request.target is Pickable:
		request.target.pickup(request.instigator)

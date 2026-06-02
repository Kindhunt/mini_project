extends Node

func try_action(player: Entity, action_type: GlobalEnums.ActionType, 
				ray: RayCast3D, hand_item: Pickable) -> void:
	var request = InteractionRequest.new()
	request.instigator = player
	request.target = ray.get_collider() if ray.is_colliding() else null
	request.held_item = hand_item
	request.action_type = action_type
	
	action(request)

func action(request: InteractionRequest) -> void:
	if request.target and request.target is Interactable \
		and request.action_type == GlobalEnums.ActionType.INTERACT:
		if request.target.handle_interaction(request):
			return

	if request.held_item and request.held_item is Interactable \
		and request.action_type == GlobalEnums.ActionType.USE:
		if request.held_item.handle_interaction(request):
			return

extends Handler

@onready var player: Entity = $"../.."
@onready var ray: RayCast3D = $"../../Camera/Ray"

var hand_item: Pickable = null

func _ready() -> void:
	GlobalSignals.equip_hand_item.connect(_on_equip_hand_item)

func _input(event: InputEvent) -> void:
	if is_enabled:
		if event.is_action_pressed("interact"):
			player.interaction.try_action(player, GlobalEnums.ActionType.INTERACT, ray, hand_item)
		if event.is_action_pressed("use"):
			player.interaction.try_action(player, GlobalEnums.ActionType.USE, ray, hand_item)

func _on_equip_hand_item(item: Pickable):
	hand_item = item

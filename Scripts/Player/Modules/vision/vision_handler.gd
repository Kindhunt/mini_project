extends Handler

@onready var player: Entity = $"../.."
@onready var camera: Camera3D = $"../../Camera"

func _input(event: InputEvent) -> void:
	if is_enabled:
		if event is InputEventMouseMotion:
			player.vision.execute(player, camera, event)

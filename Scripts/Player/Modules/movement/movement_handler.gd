extends Handler

@onready var player: CharacterBody3D = $"../.."


func _physics_process(delta: float) -> void:
	if is_enabled:
		player.movement.execute(player, delta)

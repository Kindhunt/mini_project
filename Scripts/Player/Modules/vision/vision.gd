extends Node

const SENSE_MUL = 0.0001

func execute(player: Entity, camera: Camera3D, event: InputEventMouseMotion) -> void:
	player.rotation.y -= event.relative.x * SENSE_MUL * player.SENSE
	camera.rotation.x -= event.relative.y * SENSE_MUL * player.SENSE
	camera.rotation.x = clamp(camera.rotation.x, -1.5, 1.5)

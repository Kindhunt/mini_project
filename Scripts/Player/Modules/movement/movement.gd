extends Node

func execute(player: Entity, delta: float) -> void:
	if not player.is_on_floor():
		player.velocity += player.get_gravity() * delta

	if Input.is_action_pressed("jump") and player.is_on_floor():
		player.velocity.y = player.JUMP_VELOCITY

	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var direction := (player.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		player.velocity.x = direction.x * player.SPEED
		player.velocity.z = direction.z * player.SPEED
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, player.SPEED)
		player.velocity.z = move_toward(player.velocity.z, 0, player.SPEED)

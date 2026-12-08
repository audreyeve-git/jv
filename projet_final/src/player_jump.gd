extends BaseState
class_name PlayerJump

@export var player : Player

func physics_update(delta: float) -> void:
	player.animated_sprite.play("jump")
	player.apply_gravity(delta)
	player.move_horizontal()

	if Input.is_action_pressed("attack"):
		Transitioned.emit(self, "Attack")
	elif Input.is_action_just_pressed("jump") and player.is_on_wall_only():
		player.wall_jump()
	elif player.wall_jump_lock <= 0.0 and player.is_grabbing_wall():
		Transitioned.emit(self, "Wall")
	elif player.is_on_floor():
		Transitioned.emit(self, "Run" if player.direction != 0.0 else "Idle")
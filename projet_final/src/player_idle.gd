extends BaseState
class_name PlayerIdle

@export var player : Player

func physics_update(delta: float) -> void:
	player.animated_sprite.play("standing")
	player.apply_gravity(delta)
	player.move_horizontal()

	if Input.is_action_pressed("attack"):
		Transitioned.emit(self, "Attack")
	elif Input.is_action_just_pressed("jump"):
		Sfx.play(Sfx.JUMP)
		player.velocity.y = Player.JUMP_VELOCITY
		Transitioned.emit(self, "Jump")
	elif not player.is_on_floor():
		Transitioned.emit(self, "Jump")
	elif player.direction != 0.0:
		Transitioned.emit(self, "Run")
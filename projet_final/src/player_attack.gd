extends BaseState
class_name PlayerAttack

@export var player : Player

func enter() -> void:
	Sfx.play(Sfx.ATTACK)

func physics_update(delta: float) -> void:
	player.animated_sprite.play("attack")
	player.apply_gravity(delta)
	player.move_horizontal()

	if Input.is_action_just_pressed("jump") and player.is_on_floor():
		player.velocity.y = Player.JUMP_VELOCITY

	if not Input.is_action_pressed("attack"):
		if not player.is_on_floor():
			Transitioned.emit(self, "Jump")
		elif player.direction != 0.0:
			Transitioned.emit(self, "Run")
		else:
			Transitioned.emit(self, "Idle")
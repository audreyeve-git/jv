extends BaseState
class_name PlayerWall

@export var player : Player

const WALL_SLIDE_SPEED = 80.0
const CLIMB_SPEED = 120.0
const LEDGE_BOOST = -300.0

var side : float = 0.0

func enter() -> void:
	side = sign(player.direction)
	player.wall_dir = side

func exit() -> void:
	player.wall_dir = 0.0

func physics_update(delta: float) -> void:
	player.animated_sprite.play("jump")
	player.apply_gravity(delta)
	player.move_horizontal()
	player.velocity.y = minf(player.velocity.y, WALL_SLIDE_SPEED)

	if Input.is_action_pressed("climb_up"):
		player.velocity.y = -CLIMB_SPEED
	elif Input.is_action_pressed("climb_down"):
		player.velocity.y = CLIMB_SPEED

	if Input.is_action_just_pressed("jump"):
		player.wall_jump()
		Transitioned.emit(self, "Jump")
	elif player.is_on_floor():
		Transitioned.emit(self, "Run" if player.direction != 0.0 else "Idle")
	elif not player.is_grabbing_wall():
		if Input.is_action_pressed("climb_up") and player.direction != 0.0 \
				and sign(player.direction) == side and not player.is_on_wall():
			player.velocity.y = LEDGE_BOOST
			player.velocity.x = side * Player.SPEED
			player.wall_jump_lock = 0.2
		Transitioned.emit(self, "Jump")
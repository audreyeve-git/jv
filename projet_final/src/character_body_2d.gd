extends CharacterBody2D
class_name Player

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const WALL_JUMP_PUSH = 300.0
const WALL_JUMP_LOCK = 0.15

const ROTATE_SPEED = 15.0
const WALL_GAP = 7.0

var followers : Array[Node2D] = []
var direction : float = 0.0
var wall_dir : float = 0.0
var wall_jump_lock : float = 0.0
var invincible : bool = false

@onready var animated_sprite : AnimatedSprite2D = $AnimatedSprite2D
@onready var state_machine : StateMachine = $StateMachine
@onready var sprite_base_pos : Vector2 = animated_sprite.position


func _physics_process(delta: float) -> void:
	direction = Input.get_axis("left", "right")
	wall_jump_lock -= delta
	_update_sprite(delta)
	move_and_slide()



func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

func move_horizontal() -> void:
	if wall_jump_lock > 0.0:
		return
	if direction != 0.0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

func is_grabbing_wall() -> bool:
	return is_on_wall_only() and direction != 0.0 \
			and sign(direction) == -sign(get_wall_normal().x)

func wall_jump() -> void:
	
	velocity.y = JUMP_VELOCITY
	velocity.x = get_wall_normal().x * WALL_JUMP_PUSH
	wall_jump_lock = WALL_JUMP_LOCK

func is_attacking() -> bool:
	return state_machine.current_state is PlayerAttack


# orientation sprite pos

func _update_sprite(delta: float) -> void:
	var target_rotation : float = 0.0
	var target_offset : Vector2 = Vector2.ZERO

	if wall_dir != 0.0:
		target_rotation = -wall_dir * deg_to_rad(90.0)       # pieds vers le mur
		target_offset = Vector2(wall_dir * WALL_GAP, 0.0)
	elif direction != 0.0:
		animated_sprite.flip_h = direction < 0.0

	animated_sprite.rotation = lerp_angle(animated_sprite.rotation, target_rotation, ROTATE_SPEED * delta)
	animated_sprite.position = animated_sprite.position.lerp(sprite_base_pos + target_offset, ROTATE_SPEED * delta)


#vies

func hurt() -> void:
	if invincible:
		return
	GameState.lose_life()
	if GameState.lives == 0:
		Sfx.play(Sfx.BIG_BOUM)
		return
	Sfx.play(Sfx.BOUM)
	invincible = true
	velocity.y = -250.0
	var tween := create_tween().set_loops(5)
	tween.tween_property(animated_sprite, "modulate:a", 0.3, 0.1)
	tween.tween_property(animated_sprite, "modulate:a", 1.0, 0.1)
	await tween.finished
	invincible = false

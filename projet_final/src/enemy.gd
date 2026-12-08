extends CharacterBody2D

const SPEED = 100.0
const DEATH_HOP = -250.0

var direction = -1
var is_dead : bool = false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_dead:
		move_and_slide()
		return

	if not $RayCast2D.is_colliding():
		direction *= -1
		$RayCast2D.target_position.x *= -1

	velocity.x = direction * SPEED

	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if is_dead:
		return
	if body.is_attacking():
		die()
	else:
		body.hurt()


func die() -> void:
	is_dead = true
	Sfx.play(Sfx.ENEMY)
	set_deferred("collision_layer", 0)
	set_deferred("collision_mask", 0)
	$Area2D.set_deferred("monitoring", false)
	velocity = Vector2(0, DEATH_HOP)
	$AnimatedSprite2D.flip_v = true
	await get_tree().create_timer(2.0).timeout    # on le laisse tomber hors de l'écran
	queue_free()
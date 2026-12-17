extends Area2D

@export var top_speed : float = 500.0
@export var top_steer : float = 500.0
@export var gap : float = 40.0
@export var slow_radius : float = 100.0

@export var wander_speed : float = 80.0
@export var flee_speed : float = 250.0
@export var free_steer : float = 400.0
@export var flee_radius : float = 200.0
@export var home_radius : float = 150.0
@export var wander_jitter : float = 4.0

var velocity : Vector2 = Vector2.ZERO # vitesse actuelle du papillon
var saved : bool = false
var player : Player 
var home : Vector2 # sa position du départ où il revient sans cesse
var wander_angle : float = randf() * TAU # angle où erre le papillon

func _ready() -> void:
	home = global_position

# choisit force de braquage et ajoute à la vitesse et déplace le papillon
func _physics_process(delta : float) -> void:
	var steer : Vector2
	var max_speed : float

	if saved:
		steer = _follow_steering()
		max_speed = top_speed
	else:
		steer = _free_steering(delta)
		max_speed = flee_speed

	velocity += steer * delta
	velocity = velocity.limit_length(max_speed)
	global_position += velocity * delta

# fuit le joueur si proche sinon erre autour de home
func _free_steering(delta : float) -> Vector2:
	var desired : Vector2
	var p : Node2D = get_tree().get_first_node_in_group("player")

	if p and global_position.distance_to(p.global_position) < flee_radius:
		# fuir : la direction opposée au joueur + à pleine vitesse de fuite
		desired = (global_position - p.global_position).normalized() * flee_speed
	else:
		wander_angle += randf_range(-wander_jitter, wander_jitter) * delta
		desired = Vector2.from_angle(wander_angle) * wander_speed

		var to_home : Vector2 = home - global_position
		if to_home.length() > home_radius:
			desired = to_home.normalized() * wander_speed
			wander_angle = to_home.angle() #continuer dans cette direction ensuite

	return (desired - velocity).limit_length(free_steer)

# calcule force braquage d'un papillon sauvé
func _follow_steering() -> Vector2:
	var leader : Node2D = _get_leader()
	var from_leader : Vector2 = global_position - leader.global_position
	var target : Vector2 = leader.global_position + from_leader.normalized() * gap
	return _steering(target)

# choisi leader (papillon ou joueur)
func _get_leader() -> Node2D:
	var i : int = player.followers.find(self)
	if i <= 0:
		return player
	return player.followers[i - 1]

#calcule force de braquage pour atteindre une position cible
func _steering(target : Vector2) -> Vector2:
	var to_target : Vector2 = target - global_position
	var distance : float = to_target.length()
	var desired : Vector2 = to_target.normalized() * top_speed
	if distance < slow_radius:
		desired *= distance / slow_radius # ralentir en approchant (arrivée en douceur)
	return (desired - velocity).limit_length(top_steer)

# capturé
func _on_body_entered(body : Node2D) -> void:
	if saved or not body.is_in_group("player"):
		return
	Sfx.play(Sfx.BUTTERFLY)
	GameState.add_butterfly()
	player = body as Player
	player.followers.append(self)
	saved = true

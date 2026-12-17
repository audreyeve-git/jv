extends Area2D

@export_file("*.tscn") var next_level : String
@export var required_butterflies : int = 3
@export var is_final : bool = false

@onready var sprite : Sprite2D = $Sprite2D
@onready var particles : CPUParticles2D = $CPUParticles2D

var is_open := false
var finished := false

func _ready() -> void:
	GameState.set_required(required_butterflies)
	GameState.butterflies_changed.connect(_on_butterflies_changed)
	_update_state()

func _on_butterflies_changed(_count : int) -> void:
	_update_state()

func _update_state() -> void:
	is_open = GameState.butterflies >= required_butterflies
	particles.emitting = is_open
	sprite.modulate = Color.WHITE if is_open else Color(0.4, 0.4, 0.4, 0.6)

func _on_body_entered(body: Node2D) -> void:
	if finished or not body.is_in_group("player") or not is_open:
		return
	if is_final:
		finished = true
		GameState.show_end(GameState.Ending.WIN)
		return
	if next_level == "":
		push_warning("Le portail n'a pas de niveau suivant.")
		return
	finished = true
	GameState.next_level_path = next_level
	GameState.show_end(GameState.Ending.LEVEL)
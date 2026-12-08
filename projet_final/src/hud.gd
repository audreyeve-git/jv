extends CanvasLayer

@onready var lifes_box : HBoxContainer = %LifesBoxContainer
@onready var butterfly_label : Label = %ButterflyLabel
@onready var level_label : Label = %LevelLabel

func _ready() -> void:
	GameState.lives_changed.connect(_update_lives)
	GameState.butterflies_changed.connect(_update_butterflies)
	GameState.required_changed.connect(_on_required_changed)
	GameState.level_started.connect(_on_level_started)
	_update_lives(GameState.lives)              # affichage initial
	_update_butterflies(GameState.butterflies)

func _update_lives(lives : int) -> void:
	for i in lifes_box.get_child_count():
		if i < lives:
			lifes_box.get_child(i).modulate = Color.WHITE #vies restantes
		else:
			lifes_box.get_child(i).modulate = Color(0.2, 0.2, 0.2, 0.5) # vies perdues

func _update_butterflies(count : int) -> void:
	butterfly_label.text = "Papillons : %d / %d" % [count, GameState.required_butterflies]

func _on_required_changed(_required : int) -> void:
	_update_butterflies(GameState.butterflies)

func _on_level_started(number : int) -> void:
	level_label.text = "Niveau %d / %d" % [number, GameState.TOTAL_LEVELS]

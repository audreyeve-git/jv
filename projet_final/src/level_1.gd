extends Node2D

@export var level_number : int = 1

func _ready() -> void:
	GameState.start_level(level_number)
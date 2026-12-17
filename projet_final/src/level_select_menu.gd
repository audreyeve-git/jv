class_name LevelSelectMenu
extends Control

signal closed

const LEVELS : Array[String] = [
	"res://level_1.tscn",
	"res://level_2.tscn",
	"res://level_3.tscn",
]

@onready var level1_button : Button = %Level1Button
@onready var level2_button : Button = %Level2Button
@onready var level3_button : Button = %Level3Button
@onready var back_button : Button = %BackButton

func _ready() -> void:
	level1_button.pressed.connect(_start_level.bind(0))
	level2_button.pressed.connect(_start_level.bind(1))
	level3_button.pressed.connect(_start_level.bind(2))
	back_button.pressed.connect(_on_back_pressed)

func open() -> void:
	show()
	level1_button.grab_focus()

func _start_level(index : int) -> void:
	GameState.reset()
	get_tree().change_scene_to_file(LEVELS[index])

func _on_back_pressed() -> void:
	hide()
	closed.emit()
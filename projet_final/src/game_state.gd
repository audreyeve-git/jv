extends Node

signal lives_changed(lives : int)
signal game_over
signal butterflies_changed(count : int)
signal required_changed(required : int)
signal level_started(number : int)

enum Ending { WIN, LOSE, LEVEL }

const MAX_LIVES : int = 3
const TOTAL_LEVELS : int = 3
const FIRST_LEVEL : String = "res://level_1.tscn"
const END_SCENE : String = "res://end_scene.tscn"

var lives : int = MAX_LIVES
var butterflies : int = 0
var butterflies_at_start_level : int = 0
var required_butterflies : int = 0
var level_number : int = 1
var current_level : String = FIRST_LEVEL
var ending : Ending = Ending.LOSE
var next_level_path : String = ""

func _ready() -> void:
	game_over.connect(_on_game_over)

func start_level(number : int) -> void:
	level_number = number
	level_started.emit(number)
	butterflies_at_start_level = butterflies
	lives = MAX_LIVES
	lives_changed.emit(lives)
	current_level = get_tree().current_scene.scene_file_path

func set_required(count : int) -> void:
	required_butterflies = count
	required_changed.emit(count)

func reset() -> void: #nouvelle partie = 3 vies
	lives = MAX_LIVES
	lives_changed.emit(lives)
	butterflies = 0
	butterflies_changed.emit(butterflies)

func lose_life() -> void: #touché par un ennemi = -1 vie
	lives = maxi(lives - 1, 0)
	lives_changed.emit(lives)
	if lives == 0:
		game_over.emit()

func kill() -> void: #tomber = mort
	lives = 0
	lives_changed.emit(lives)
	game_over.emit()

func gain_life() -> bool: #false si vies pleines
	if lives >= MAX_LIVES:
		return false
	lives += 1
	lives_changed.emit(lives)
	return true

func add_butterfly() -> void:
	butterflies += 1
	butterflies_changed.emit(butterflies)

func _on_game_over() -> void:
	show_end(Ending.LOSE)

func show_end(result : Ending) -> void:
	ending = result
	get_tree().change_scene_to_file.call_deferred(END_SCENE)

func retry_level() -> void:
	lives = MAX_LIVES
	lives_changed.emit(lives)
	butterflies = butterflies_at_start_level
	butterflies_changed.emit(butterflies)
	get_tree().change_scene_to_file(current_level)

func restart_game() -> void:
	reset()
	get_tree().change_scene_to_file(FIRST_LEVEL)

func go_next_level() -> void:
	get_tree().change_scene_to_file(next_level_path)

#RACCOURCIS SCÈNES DE FIN
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("fin_victoire"):
		show_end(Ending.WIN)
	elif event.is_action_pressed("fin_defaite"):
		show_end(Ending.LOSE)

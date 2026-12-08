extends Control

# Associer les btn
@onready var start_button: Button = %StartButton
@onready var options_button: Button = %OptionsButton
@onready var quit_button: Button = %QuitButton
@onready var options_menu: OptionsMenu = $OptionsMenuControl
@onready var menu_box: Control = $CenterContainer
@onready var instructions_button : Button = %InstructionsButton
@onready var instructions_menu : InstructionsMenu = $InstructionsMenu

# Brancher les btn aux fct
func _ready() -> void:
	start_button.pressed.connect(_on_start_pressed)
	options_button.pressed.connect(_on_options_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	options_menu.closed.connect(_on_options_closed)
	instructions_button.pressed.connect(_on_instructions_pressed)
	instructions_menu.closed.connect(_on_instructions_closed)

	start_button.grab_focus()

func _on_instructions_pressed() -> void:
	menu_box.hide()
	instructions_menu.open()

func _on_instructions_closed() -> void:
	menu_box.show()
	instructions_button.grab_focus()

func _on_options_pressed() -> void:
	menu_box.hide()
	options_menu.open()

func _on_options_closed() -> void:
	menu_box.show()
	options_button.grab_focus()

func _on_start_pressed() -> void:
	GameState.reset()
	get_tree().change_scene_to_file("res://level_1.tscn")



func _on_quit_pressed() -> void:
	get_tree().quit()

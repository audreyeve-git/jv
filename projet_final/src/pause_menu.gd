class_name PauseMenu
extends CanvasLayer

@onready var resume_button : Button = %ResumeButton
@onready var options_button : Button = %OptionsButton
@onready var main_menu_button : Button = %MainMenuButton
@onready var options_menu : OptionsMenu = $OptionsMenuControl
@onready var menu_box : Control = $Root/CenterContainer ######
@onready var instructions_button : Button = %InstructionsButton
@onready var instructions_menu : InstructionsMenu = $InstructionsMenu


func _ready() -> void:
	hide()
	resume_button.pressed.connect(resume)
	options_button.pressed.connect(_on_options_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	options_menu.closed.connect(_on_options_closed)
	instructions_button.pressed.connect(_on_instructions_pressed)
	instructions_menu.closed.connect(_on_instructions_closed)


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

func _unhandled_input(event : InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if visible:
			resume()
		else:
			pause()
		get_viewport().set_input_as_handled()

func pause() -> void:
	get_tree().paused = true
	show()
	resume_button.grab_focus()

func resume() -> void:
	get_tree().paused = false
	options_menu.hide()
	menu_box.show()
	hide()
	instructions_menu.hide()

func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu_control.tscn")

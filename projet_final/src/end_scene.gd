extends Control

@onready var title_label : Label = %TitleLabel
@onready var message_label : Label = %MessageLabel
@onready var retry_button : Button = %RetryButton
@onready var restart_button : Button = %RestartButton
@onready var menu_button : Button = %MenuButton
@onready var quit_button : Button = %QuitButton
@onready var next_button : Button = %NextButton

func _ready() -> void:
	retry_button.pressed.connect(GameState.retry_level)
	restart_button.pressed.connect(GameState.restart_game)
	menu_button.pressed.connect(_on_menu_pressed)
	quit_button.pressed.connect(get_tree().quit)
	next_button.pressed.connect(GameState.go_next_level)

	if GameState.ending == GameState.Ending.WIN:
		title_label.text = "Victoire !"
		message_label.text = "%d papillons ont été sauvés !" % GameState.butterflies
		retry_button.hide()
		Sfx.play(Sfx.VICTORY)
		restart_button.grab_focus()
	elif GameState.ending == GameState.Ending.LEVEL:
		title_label.text = "Niveau %d réussi !" % GameState.level_number
		message_label.text = "Papillons sauvés : %d" % GameState.butterflies
		retry_button.hide()
		next_button.show()
		Sfx.play(Sfx.VICTORY)
		next_button.grab_focus()
	else:
		title_label.text = "Défaite..."
		message_label.text = "Papillons sauvés : %d" % GameState.butterflies_at_start_level
		Sfx.play(Sfx.GAME_OVER)
		retry_button.grab_focus()

func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu_control.tscn")

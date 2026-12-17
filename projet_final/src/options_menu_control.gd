class_name OptionsMenu
extends Control

signal closed

@onready var music_slider : HSlider = %MusicSlider
@onready var sfx_slider : HSlider = %SoundEffectSlider
@onready var fullscreen_check : CheckBox = %FullScreenCheckBox
@onready var back_button : Button = %BackButton

var music_bus : int = AudioServer.get_bus_index("Musique")
var sfx_bus : int = AudioServer.get_bus_index("Effets")

func _ready() -> void:
	# Afficher le volume actuel des bus sur les curseurs
	music_slider.value = db_to_linear(AudioServer.get_bus_volume_db(music_bus))
	sfx_slider.value = db_to_linear(AudioServer.get_bus_volume_db(sfx_bus))

	music_slider.value_changed.connect(_on_music_changed)
	sfx_slider.value_changed.connect(_on_sfx_changed)
	fullscreen_check.toggled.connect(_on_fullscreen_toggled)
	back_button.pressed.connect(_on_back_pressed)

func open() -> void:
	show()
	music_slider.grab_focus()

func _on_music_changed(value : float) -> void:
	AudioServer.set_bus_volume_db(music_bus, linear_to_db(value))

func _on_sfx_changed(value : float) -> void:
	AudioServer.set_bus_volume_db(sfx_bus, linear_to_db(value))

func _on_fullscreen_toggled(enabled : bool) -> void:
	if enabled:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

func _on_back_pressed() -> void:
	hide()
	closed.emit()

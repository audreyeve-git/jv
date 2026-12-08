extends Node

const BUTTERFLY : AudioStream = preload("res://sound_butterfly.wav")
const DUSTY : AudioStream = preload("res://sound_dusty.wav")

const JUMP : AudioStream = preload("res://jump.mp3")
const ATTACK : AudioStream = preload("res://attack.mp3")
const BOUM : AudioStream = preload("res://boum.mp3")
const BIG_BOUM : AudioStream = preload("res://big_boum.mp3")
const ENEMY : AudioStream = preload("res://enemy.mp3")
const GAME_OVER : AudioStream = preload("res://game_over.mp3")
const VICTORY : AudioStream = preload("res://victory.mp3")

func play(sound : AudioStream) -> void:
	var player := AudioStreamPlayer.new()
	player.stream = sound
	player.bus = "Effets"
	add_child(player)
	player.finished.connect(player.queue_free)
	player.play()
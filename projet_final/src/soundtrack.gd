extends AudioStreamPlayer


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("mute"):
		var bus = AudioServer.get_bus_index("Master")
		var muted = not AudioServer.is_bus_mute(bus)
		AudioServer.set_bus_mute(bus, muted)
		stream_paused = muted



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

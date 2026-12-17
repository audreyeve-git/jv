extends CanvasLayer

@onready var label : Label = %DebugLabel

var mem_min : int = -1 # -1 = pas encore mesuré
var mem_max : int = 0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS #fonctionne même en pause
	hide()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("debug"):
		visible = not visible

func _process(_delta: float) -> void:
	#Suivre mémoire en tout temps
	var mem : int = OS.get_static_memory_usage()
	if mem_min == -1 or mem < mem_min:
		mem_min = mem
	if mem > mem_max:
		mem_max = mem

	if not visible:
		return

	label.text = "FPS : %d\nMémoire : %.1f Mo\nMin : %.1f Mo\nMax : %.1f Mo" % [
		Engine.get_frames_per_second(),
		mem / 1048576.0,
		mem_min / 1048576.0,
		mem_max / 1048576.0
	]
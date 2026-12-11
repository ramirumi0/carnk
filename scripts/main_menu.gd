extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_playbutton_pressed() -> void:
	#print("play")
	hide()
	$"../player".speed = 0
	$"../player/Timer".start()
	$"../death screen".visible = false
	$"../player".points = 0
	$"../Msuic". pitch_scale = 1.4


func _on_guide_button_pressed() -> void:
	$guidePanel.show()


func _on_xbutton_pressed() -> void:
	$guidePanel.hide()

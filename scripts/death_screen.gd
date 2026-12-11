extends Control


# Called when the node enters the scene tree for the first time.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$"score label".text = "score:" + str(int($"../player".points))



func _on_button_pressed() -> void:
	$"../player".position = Vector3(0,0,0)
	$"../player".speed = 0
	$"../player".fuel = 1000
	$"../player/knob".rotation.x = deg_to_rad(40)
	$"../player/knob".rotate_z(deg_to_rad(-36))
	$"../main menu".visible = true
	$"../player".gameover = false
	$"../CSGBox3D".global_position.z = 52.7
	$"../CSGBox3D2".global_position.z = 164.7
	$"../fastwall".global_position.z = randf_range(100,700)
	$"../slowWall1".global_position.z = randf_range(200,700)
	$"../slowWall2".global_position.z = randf_range(200,700)
	$"../slowWall3".global_position.z = 3000
	hide()

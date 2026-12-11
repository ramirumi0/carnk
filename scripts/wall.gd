extends StaticBody3D


func _ready() -> void:
	if global_position.z < 3000:
		position.z = randf_range(200,700) 



func _on_area_3d_body_entered(_body: Node3D) -> void:
	#print("its working")
	if $"../player".speed >30:
		position.z += randf_range(200,700)
		$"../player/wallAudio".play()
		$"../player".points += 30 
	else:
		$"../player".fuel -= 50
		$"../player".velocity.z = -50
		$"../player".speed = 10
		$"../player/knob".rotation.x = deg_to_rad(40)
		$"../player/knob".rotation.y = deg_to_rad(-90)
		$"../player/knob".rotation.z = deg_to_rad(-90)
		$"../player/knobAudio".pitch_scale = 0.2
		$"../player/knobAudio".play()
		position.z += randf_range(200,700)
		if $"../player".fuel > 999:
			$"../player".fuel = 1000
	

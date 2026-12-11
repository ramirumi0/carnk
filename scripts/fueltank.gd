extends Area3D






func _on_body_entered(_body: Node3D) -> void:
	#print("HI")
	position.z += randf_range(700,1000)
	if $"../player".fuel < 1000:
		$"../player".fuel = 1000

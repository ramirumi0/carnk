extends CharacterBody3D

var coinresult = 1
var fuel = 1000
var speed = 0
var speed_multiplier = 1
var points = 0
var moving = false
var inshop = false
var lastspeed = 10
var gameover= false
var infFuel = preload("res://scenes/infinite_fuel.tscn")
var infFuelins = infFuel.instantiate()
var haspowerup = 0
func _ready() -> void:
	$knob.rotate_z(deg_to_rad(-36))
	
	


func _process(delta: float) -> void:
	$Label3D.text = "speed:" +str(speed)
	$fuellabel.text = "fuel:" + str(int(fuel))
	$pointsLabel.text = "score:" + str(int(points))
	
	if Engine.time_scale > 1:
		$"2x speed label".text = "2x speed" + str(int($"2x speed timer".time_left + 1))
	else:
		$"2x speed label".text = ""
	
	if inshop == false:
		$timerlabel.text = "powerUp in:" + str(int($Timer.time_left + 1))
	else:
		$timerlabel.text = ""
	velocity += get_gravity()
	
	speed_multiplier += 0.04 * delta
	if fuel >0:
		velocity.z = lerpf(velocity.z,speed * speed_multiplier,delta*2)
	else:
		velocity.z = lerpf(velocity.z,0,delta*2)
	if Input.is_action_just_pressed("spin") and speed <60 and inshop == false and $"../main menu".visible == false and gameover == false:
		$knobAudio.pitch_scale =1
		speed += 10
		$knob.rotate_z(deg_to_rad(36))
		$knobAudio.play()
		
	
	if Input.is_action_just_pressed("slower") and speed > 10 and gameover == false:
		$knobAudio.pitch_scale =1
		speed -= 10
		$knob.rotate_z(deg_to_rad(-36))
		
		$knobAudio.play()
	
	if fuel > 0 and speed > 0:
		if speed <= 60:
			fuel -= 1*speed*speed_multiplier * delta
		moving = true
	else:
		moving = false
	
	if fuel < 200:
		$fuellabel.modulate = Color.RED
	else: 
		$fuellabel.modulate = Color.WHITE
	
	
	if moving == true:
		points += 0.1*velocity.z * delta
		$carAudio.play()
		$carAudio.pitch_scale = lerp($carAudio.pitch_scale,speed*0.06,delta*2)
	
	if position.z - 20 > $"../CSGBox3D".global_position.z + 56 :
		$"../CSGBox3D".position.z += 224
	
	if position.z - 20> $"../CSGBox3D2".global_position.z + 56 :
		$"../CSGBox3D2".position.z += 224
	
	
	if Input.is_action_just_pressed("powerUp") and haspowerup == 1 and gameover == false:
		infFuelins.queue_free()
		haspowerup = 0
		$powerupAudio.play()
		if infFuelins.powerupMode == 1:
			fuel = 3000
		elif infFuelins.powerupMode == 2:
			speed = 110
			$knob.rotation.x = deg_to_rad(340)
			$knobAudio.pitch_scale = 1.5
			$knobAudio.play()
		elif infFuelins.powerupMode == 3:
			points += 100
		elif infFuelins.powerupMode == 4:
			$weaponAudio.play()
			if $weaponRayCast.is_colliding():
				$weaponRayCast.get_collider().position.z += randf_range(200,1200)
		elif infFuelins.powerupMode == 5:
			$"2x speed timer".start()
			Engine.time_scale = 2
	
	
	
	if inshop == true and gameover == false:
		inshop = false
		$Timer.start()
		inshop = false
		if haspowerup == 0:
			infFuelins = infFuel.instantiate()
			get_tree().current_scene.add_child(infFuelins)
			infFuelins.position = $powerUpPos.global_position
			infFuelins.visible = true
			haspowerup += 1
	
	if position.y <= -1:
		position.y = 0
	
	
	if fuel <= 0:
		gameover = true
		velocity.z = 0
	if gameover == true:
		$"../death screen".visible = true
		$knob.rotation.x = deg_to_rad(40)  
		$knob.rotation.y = deg_to_rad(-90)
		$knob.rotation.z = deg_to_rad(-90)
		Engine.time_scale = 1
		$"../Msuic".pitch_scale = 1
	move_and_slide()


func _on_timer_timeout() -> void:
	inshop = true



func _on_x_speed_timer_timeout() -> void:
	Engine.time_scale = 1

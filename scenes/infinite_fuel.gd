extends Node3D
var powerupMode = randi_range(1,5)
var game = preload("res://scenes/game.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	powerupMode = randi_range(1,5)
	if powerupMode == 1:
		$powerUpTwo.visible = false
		$powerUpOne.visible = true
		$powerUpThree.visible = false
		$powerUp4.visible = false
		$powerUp5.visible = false
	elif powerupMode == 2:
		$powerUpOne.visible = false
		$powerUpTwo.visible = true
		$powerUpThree.visible = false
		$powerUp4.visible = false
		$powerUp5.visible = false
	elif powerupMode == 3:
		$powerUpThree.visible = true
		$powerUpOne.visible = false
		$powerUpTwo.visible = false
		$powerUp4.visible = false
		$powerUp5.visible = false
	elif powerupMode == 4:
		$powerUp4.visible = true
		$powerUpOne.visible = false
		$powerUpTwo.visible = false
		$powerUpThree.visible = false
		$powerUp5.visible = false
	elif powerupMode == 5:
		$powerUp5.visible = true
		$powerUp4.visible = false
		$powerUpOne.visible = false
		$powerUpTwo.visible = false
		$powerUpThree.visible = false
	elif powerupMode == 0:
		$powerUp5.visible = false
		$powerUp4.visible = false
		$powerUpOne.visible = false
		$powerUpTwo.visible = false
		$powerUpThree.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	position = $"../player/powerUpPos".global_position
	

extends Sprite2D

var frames = 1
var check = false
var all_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE.png")
var all_not_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE_ALL.png")
var freddy_and_chica_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE_BONNIE.png")
var bonnie_and_freddy_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE_CHICA.png")
var all_looking_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE_LOOKING.png")

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.camera_off == true:
		$Timer.set_paused(true)
		$Timer2.set_paused(true)
	if check == true:
		position.x += frames
	if position.x >= 760:
		frames = 0
		$Timer.set_paused(false)
	if 331 >= position.x:
		frames = 0
		$Timer2.set_paused(false)
	
	


func _on_timer_timeout():
	if position.x >= 760:
		frames = -1


func _on_timer_2_timeout():
	if 331 >= position.x:
		frames = 1


func _on_timer_3_timeout():
	check = true


func _on_cam_1a_pressed():
	pass # Replace with function body.

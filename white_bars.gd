extends Sprite2D

var check = false
var check1 = false
var check2 = false
var check3 = false
var check4 = false


var bar1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/8.png")
var bar2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/21.png")
var bar3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/22.png")
var bar4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/10.png")
var bar5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/23.png")



@onready var bar = get_node(".")


# Called when the node enters the scene tree for the first time.
func _ready():
	self.modulate = Color(1, 1, 1, 0)
	$bar.set_paused(true)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_cam_1a_pressed():
	pass
	


func _on_bar_timeout():
	if check == false:
		self.modulate = Color(1, 1, 1, 1)
		$cam_change.play()
		bar.set_texture(bar5)
		check = true
		return
	if check1 == false && check == true:
		bar.set_texture(bar1)
		check1 = true
		return
	if check1 == true && check2 == false && check == true:
		bar.set_texture(bar2)
		check2 = true
		return
	if check1 == true && check2 == true && check3 == false && check == true:
		bar.set_texture(bar3)
		check2 = true
		check1 = true
		check3 = true
		return
	if check1 == true && check2 == true && check3 == true && check4 == false && check == true:
		bar.set_texture(bar4)
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		self.modulate = Color(1, 1, 1, 0)
		$cam_change.stop()
		$bar.set_paused(true)
		return


func _on_cam_1a_hi():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)
	


func _on_cam_1b_hi():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)


func _on_cam_5_hi():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)


func _on_cam_6_hi():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)


func _on_cam_7_hi():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)


func _on_cam_1c_hi():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)


func _on_cam_3_hi():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)


func _on_cam_2a_hi():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)


func _on_cam_2b_hi():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)


func _on_cam_4b_hi():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)


func _on_cam_4a_hi():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)


func _on_stage_flash():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)


func _on_stage_3_flash():
	if $bar.paused == false:
		check2 = false
		check1 = false
		check = false
		check3 = false
		check4 = false
		$bar.start()
	else:
		$bar.set_paused(false)

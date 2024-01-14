extends Sprite2D

var check3 = true
var check2 = true
var nope = true
var na = false
var frames = 1
var check = false
var hi = true
var tex = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/FOXY_RUNNING/30.png")
# Called when the node enters the scene tree for the first time.
func _ready():
	self.modulate = Color(1, 1, 1, 0)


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




func _on_where_camera_is_west_hall():
	if AllGlobalValues.hide == true:
		na = false
	if na == false:
		self.modulate = Color(1, 1, 1, 0)
	if na == true:	
		self.modulate = Color(1, 1, 1, 1)
	if self.texture == tex:
		self.modulate = Color(1, 1, 1, 0)
	if $foxy_running.is_playing():
			if AllGlobalValues.check == true:
				na = false
				AllGlobalValues.check = false
	if AllGlobalValues.foxy_phase == 3 && check2 == true && check3 == true:
		check3 = false
		AllGlobalValues.foxy_check = true
		AllGlobalValues.check = false
		na = true
		$foxy_running.play("foxy_run")
		if $foxy_running.is_playing() == false:
			check3 = true
			self.modulate = Color(1, 1, 1, 0)



func _on_stage_make_vanish():
	self.modulate = Color(1, 1, 1, 0)


func _on_timer_timeout():
	if position.x >= 760:
		frames = -1


func _on_timer_2_timeout():
	if 331 >= position.x:
		frames = 1


func _on_timer_3_timeout():
	check = true



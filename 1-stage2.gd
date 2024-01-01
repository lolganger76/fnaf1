extends Sprite2D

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
	self.modulate = Color(1, 1, 1, 1)
	if AllGlobalValues.foxy_phase != 3 || self.texture == tex:
		self.modulate = Color(1, 1, 1, 0)
	if AllGlobalValues.foxy_phase == 3:
		self.modulate = Color(1, 1, 1, 1)
		$running_noise.play()
		$foxy_running.play("foxy_run")
		await get_tree().create_timer(2.9).timeout
		$foxy_running.stop()
		AllGlobalValues.foxy_phase = 0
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


func _on_cam_1c_hi():
	pass # Replace with function body.

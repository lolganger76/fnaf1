extends Sprite2D
signal camera()
signal camera2()
signal check()
signal check2()



const wait_time = 0.03

var frame1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/1.png")
var frame2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/2.png")
var frame3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/3.png")
var frame4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/4.png")
var frame5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/5.png")
var frame6 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/6.png")
var frame7 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/7.png")
var frame8 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/8.png")
var frame9 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/9.png")
var frame10 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/10.png")
var frame11 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/11.png")

@onready var frames = get_node(".")


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.full == 0 && frames.texture == frame11:
		$noise.play()
		frames.set_texture(frame11)
		await get_tree().create_timer(wait_time).timeout
		frames.set_texture(frame10)
		await get_tree().create_timer(wait_time).timeout
		frames.set_texture(frame9)
		await get_tree().create_timer(wait_time).timeout
		frames.set_texture(frame8)
		await get_tree().create_timer(wait_time).timeout
		frames.set_texture(frame7)
		await get_tree().create_timer(wait_time).timeout
		frames.set_texture(frame6)
		await get_tree().create_timer(wait_time).timeout
		frames.set_texture(frame5)
		await get_tree().create_timer(wait_time).timeout
		frames.set_texture(frame4)
		await get_tree().create_timer(wait_time).timeout
		frames.set_texture(frame3)
		await get_tree().create_timer(wait_time).timeout
		frames.set_texture(frame2)
		await get_tree().create_timer(wait_time).timeout
		frames.set_texture(frame1)
		await get_tree().create_timer(wait_time).timeout
		self.set_visible(false)


func _on_camera_flip_prompt_triggered():
	self.set_visible(true)
	emit_signal("camera")
	$noise1.play()
	$noise2.play()
	frames.set_texture(frame1)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame2)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame3)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame4)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame5)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame6)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame7)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame8)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame9)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame10)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame11)
	await get_tree().create_timer(wait_time).timeout
	emit_signal("camera2")
	emit_signal("check")


func _on_camera_flip_prompt_triggered_2():
	emit_signal("check2")
	emit_signal("camera")
	$noise2.stop()
	$noise1.stop()
	$noise.play()
	frames.set_texture(frame11)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame10)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame9)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame8)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame7)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame6)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame5)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame4)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame3)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame2)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame1)
	await get_tree().create_timer(wait_time).timeout
	self.set_visible(false)
	emit_signal("camera2")
	AllGlobalValues.camera_off = false
	


func _on_control_2_close_cam():
	emit_signal("check2")
	emit_signal("camera")
	$noise2.stop()
	$noise1.stop()
	$noise.play()
	frames.set_texture(frame11)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame10)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame9)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame8)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame7)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame6)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame5)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame4)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame3)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame2)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame1)
	await get_tree().create_timer(wait_time).timeout
	self.set_visible(false)
	emit_signal("camera2")
	AllGlobalValues.camera_off = false


func _on_left_light_on_close_cam():
	emit_signal("check2")
	emit_signal("camera")
	$noise2.stop()
	$noise1.stop()
	$noise.play()
	frames.set_texture(frame11)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame10)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame9)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame8)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame7)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame6)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame5)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame4)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame3)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame2)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame1)
	await get_tree().create_timer(wait_time).timeout
	self.set_visible(false)
	emit_signal("camera2")
	AllGlobalValues.camera_off = false


func _on_right_door_finally():
	emit_signal("check2")
	emit_signal("camera")
	$noise2.stop()
	$noise1.stop()
	$noise.play()
	frames.set_texture(frame11)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame10)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame9)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame8)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame7)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame6)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame5)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame4)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame3)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame2)
	await get_tree().create_timer(wait_time).timeout
	frames.set_texture(frame1)
	await get_tree().create_timer(wait_time).timeout
	self.set_visible(false)
	emit_signal("camera2")
	AllGlobalValues.camera_off = false

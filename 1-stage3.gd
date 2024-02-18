extends Sprite2D
signal flash()



var diner1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/2-DINING_AREA_CHICA.png")
var diner2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/2-DINING_AREA_CHICA2.png")
var check3 = true
var check2 = true
var nope = true
var na = false
var frames = 1
var check = false
var hi = true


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
	if AllGlobalValues.west_hall == false:
		self.modulate = Color(1, 1, 1, 0)


func _on_stage_chica():
	if AllGlobalValues.camera_flash == true && self.texture == diner1 && self.modulate == Color(1, 1, 1, 1) || AllGlobalValues.camera_flash == true && self.texture == diner2 && self.modulate == Color(1, 1, 1, 1):
		emit_signal("flash")
		print("hi")
		AllGlobalValues.camera_flash = false
	if AllGlobalValues.west_hall == true:
		self.modulate = Color(1, 1, 1, 1)
		self.set_texture(diner1)


func _on_stage_chica_2():
	if AllGlobalValues.camera_flash == true && self.texture == diner1 && self.modulate == Color(1, 1, 1, 1) || AllGlobalValues.camera_flash == true && self.texture == diner2 && self.modulate == Color(1, 1, 1, 1):
		emit_signal("flash")
		print("hil")
		AllGlobalValues.camera_flash = false
	if AllGlobalValues.west_hall == true:
		self.modulate = Color(1, 1, 1, 1)
		self.set_texture(diner2)


func _on_stage_vanishy():
	self.modulate = Color(1, 1, 1, 0)






func _on_timer_timeout():
	if position.x >= 760:
		frames = -1


func _on_timer_2_timeout():
	if 331 >= position.x:
		frames = 1


func _on_timer_3_timeout():
	check = true


func _on_timer_4_timeout():
	pass # Replace with function body.

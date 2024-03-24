extends Sprite2D

signal vanishy()
signal make_vanish()
signal flash()
signal chica()
signal chica2()

var random = RandomNumberGenerator.new()
var check2 = true
var frames = 1
var check = false
var all_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE.png")
var all_not_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE_ALL.png")
var freddy_and_chica_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE_BONNIE.png")
var freddy_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE_BONNIE_CHICA.png")
var bonnie_and_freddy_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE_CHICA.png")
var freddy_looking_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE_FREDDY_LOOKING.png")
var all_looking_in_stage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/1-STAGE_LOOKING.png")
var Dining_area_empty = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/2-DINING_AREA.png")
var pirate_cove_closed = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/3-PIRATE_COVE.png")
var foxy_peaking = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/3-PIRATE_COVE_FOXY.png")
var foxy_almost_out = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/3-PIRATE_COVE_FOXY2.png")
var foxy_out = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/3-PIRATE_COVE_FOXY3.png")
var restrooms_empty = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/4-RESTROOMS.png")
var backstage_empty = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/5-BACKSTAGE.png")
var west_hall_empty = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/6-WEST_HALL_CORNER.png")
var east_hall_empty = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/7-EAST_HALL_CORNER.png")
var supply_room_empty = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/8-SUPPLY_ROOM.png")
var west_hall_corner_empty = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/9-WEST_HALL.png")
var east_hall_corner_empty = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/10-EAST_HALL.png")
var bonnie_in_backstage = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/5-BACKSTAGE_BONNIE.png")
var bonnie_dining2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/2-DINING_AREA_BONNIE_2.0.png")
var bonnie_in_hall = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/6-WEST_HALL_CORNER_BONNIE.png")
var bonnie_in_closet = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/8-SUPPLY_ROOM_BONNIE.png")
var bonnie_w_hall = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/9-WEST_HALL_BONNIE.png")
var bonnie_in_dining = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/2-DINING_AREA_BONNIE.png")
var chica_in_restrooms2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/4-RESTROOMS_CHICA.png")
var chica_in_restrooms = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/4-RESTROOMS_CHICA2.png")
var audio1 = true
var audio2 = true
var audio3 = true
var audio4 = true



# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.chica_phase != 5:
		audio1 == true
		audio2 == true
		audio3 == true
		audio4 == true
	if AllGlobalValues.chica_phase == 0 || AllGlobalValues.chica_phase >= 3:
		emit_signal("vanishy")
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




func _on_cam_1b_hi():
	emit_signal("make_vanish")
	check2 = false
	self.modulate = Color(1, 1, 1, 1)


func _on_cam_1a_hi():
	emit_signal("make_vanish")
	check2 = false
	self.modulate = Color(1, 1, 1, 1)


func _on_cam_5_hi():
	emit_signal("make_vanish")
	check2 = false
	self.modulate = Color(1, 1, 1, 1)


func _on_cam_6_hi():
	emit_signal("make_vanish")
	check2 = false
	self.modulate = Color(0, 0, 0, 1)


func _on_cam_7_hi():
	emit_signal("make_vanish")
	check2 = false
	self.modulate = Color(1, 1, 1, 1)
	self.set_texture(restrooms_empty)


func _on_cam_1c_hi():
	emit_signal("make_vanish")
	check2 = false


func _on_cam_3_hi():
	emit_signal("make_vanish")
	self.modulate = Color(1, 1, 1, 1)


func _on_cam_2a_hi():
	var hi = true
	self.modulate = Color(1, 1, 1, 1)

func _on_cam_2b_hi():
	emit_signal("make_vanish")
	check2 = false
	self.modulate = Color(1, 1, 1, 1)



func _on_cam_4b_hi():
	emit_signal("make_vanish")
	check2 = false
	self.modulate = Color(1, 1, 1, 1)
	self.set_texture(east_hall_corner_empty)


func _on_cam_4a_hi():
	emit_signal("make_vanish")
	check2 = false
	self.modulate = Color(1, 1, 1, 1)
	self.set_texture(east_hall_empty)


func _on_where_camera_is_cove():
	self.modulate = Color(1, 1, 1, 1)
	if AllGlobalValues.foxy_phase == 0:
		self.set_texture(pirate_cove_closed)
	if AllGlobalValues.foxy_phase == 1:
		self.set_texture(foxy_peaking)
	if AllGlobalValues.foxy_phase == 2:
		self.set_texture(foxy_almost_out)
	if AllGlobalValues.foxy_phase == 3:
		self.set_texture(foxy_out)


func _on_where_camera_is_show_stage():
	if AllGlobalValues.camera_flash == true && self.texture == all_in_stage || AllGlobalValues.camera_flash == true && self.texture == bonnie_and_freddy_in_stage:
		emit_signal("flash")
		AllGlobalValues.camera_flash = false
	if AllGlobalValues.bonnie_phase == 0 && AllGlobalValues.freddy_phase == 0 && AllGlobalValues.chica_phase == 0:
		self.set_texture(all_in_stage)
	if AllGlobalValues.bonnie_phase == 0 && AllGlobalValues.freddy_phase == 0 && AllGlobalValues.chica_phase != 0:
		self.set_texture(bonnie_and_freddy_in_stage)
	if AllGlobalValues.bonnie_phase != 0 && AllGlobalValues.freddy_phase == 0 && AllGlobalValues.chica_phase == 0:
		self.set_texture(freddy_and_chica_in_stage)
	if AllGlobalValues.bonnie_phase != 0 && AllGlobalValues.freddy_phase == 0 && AllGlobalValues.chica_phase != 0:
		self.set_texture(freddy_in_stage)
	if AllGlobalValues.bonnie_phase != 0 && AllGlobalValues.freddy_phase != 0 && AllGlobalValues.chica_phase != 0:
		self.set_texture(all_not_in_stage)


func _on_where_camera_is_back_stage():
	if AllGlobalValues.camera_flash == true && self.texture == bonnie_in_backstage:
		emit_signal("flash")
		AllGlobalValues.camera_flash = false
	if AllGlobalValues.bonnie_phase == 1:
		self.set_texture(bonnie_in_backstage)
	if AllGlobalValues.bonnie_phase != 1:
		self.set_texture(backstage_empty)
	


func _on_where_camera_is_dining_area():
	if AllGlobalValues.camera_flash == true && self.texture == bonnie_in_dining || AllGlobalValues.camera_flash == true && self.texture == bonnie_dining2:
		emit_signal("flash")
		AllGlobalValues.camera_flash = false
	if AllGlobalValues.chica_phase == 1:
		emit_signal("chica")
	if AllGlobalValues.chica_phase == 2:
		emit_signal("chica2")
	if AllGlobalValues.bonnie_phase == 2:
		self.set_texture(bonnie_in_dining)
	elif AllGlobalValues.bonnie_phase == 3:
		self.set_texture(bonnie_dining2)
	if AllGlobalValues.bonnie_phase != 2 && AllGlobalValues.bonnie_phase != 3:
		self.set_texture(Dining_area_empty)


func _on_where_camera_is_west_hall():
	if AllGlobalValues.camera_flash == true && self.texture == bonnie_in_hall:
		emit_signal("flash")
		AllGlobalValues.camera_flash = false
	if AllGlobalValues.bonnie_phase == 4 && AllGlobalValues.foxy_phase != 3:
		self.set_texture(bonnie_in_hall)
	if AllGlobalValues.bonnie_phase != 4 && AllGlobalValues.foxy_phase != 3:
		self.set_texture(west_hall_empty)


func _on_where_camera_is_supply_closet():
	if AllGlobalValues.camera_flash == true && self.texture == bonnie_in_closet:
		emit_signal("flash")
		AllGlobalValues.camera_flash = false
	if AllGlobalValues.bonnie_phase == 5:
		self.set_texture(bonnie_in_closet)
	if AllGlobalValues.bonnie_phase != 5:
		self.set_texture(supply_room_empty)


func _on_where_camera_is_w_hall():
	if AllGlobalValues.camera_flash == true && self.texture == bonnie_w_hall:
		emit_signal("flash")
		AllGlobalValues.camera_flash = false
	if AllGlobalValues.bonnie_phase == 6:
		self.set_texture(bonnie_w_hall)
	if AllGlobalValues.bonnie_phase != 6:
		self.set_texture(west_hall_corner_empty)


func _on_where_camera_is_restrooms():
	if AllGlobalValues.camera_flash == true && self.texture == chica_in_restrooms || AllGlobalValues.camera_flash == true && self.texture == chica_in_restrooms2:
		emit_signal("flash")
		AllGlobalValues.camera_flash = false
	if AllGlobalValues.chica_phase == 3:
		self.set_texture(chica_in_restrooms)
	if AllGlobalValues.chica_phase == 4:
		self.set_texture(chica_in_restrooms2)
	if AllGlobalValues.chica_phase < 3 || AllGlobalValues.chica_phase > 4:
		self.set_texture(restrooms_empty)


func _on_where_camera_is_kitchen():
	if AllGlobalValues.chica_phase == 5 && audio1 == true && audio2 == true && audio3 == true && audio3 == true && audio4 == true:
		audio1 == false
		$kitchen_noises.play()
	if AllGlobalValues.chica_phase == 5 && audio1 == false && audio2 == true && audio3 == true && audio3 == true && audio4 == true:
		audio1 == false
		audio2 == false
		$kitchen_noises2.play()
	if AllGlobalValues.chica_phase == 5 && audio1 == false && audio2 == false && audio3 == false && audio3 == true && audio4 == true:
		audio1 == false
		audio2 == false
		audio3 == false
		$kitchen_noises3.play()
	if AllGlobalValues.chica_phase == 5 && audio1 == false && audio2 == false && audio3 == false && audio3 == false && audio4 == true:
		audio1 == false
		audio2 == false
		audio3 == false
		audio4 == false
		$kitchen_noises4.play()
	if AllGlobalValues.chica_phase == 5 && audio1 == false && audio2 == false && audio3 == false && audio3 == false && audio4 == false:
		audio1 == true
		audio2 == true
		audio3 == true
		audio4 == true

extends Label


signal lock_chica()
signal locked()
signal in_office()
signal flash_on()
signal lock_door()
var bonnie_position = RandomNumberGenerator.new()
var bonnie_movement_opp = RandomNumberGenerator.new()
var where = RandomNumberGenerator.new()
var hi2 = true
var hi3 = true
var hi4 = true
var hi5 = true
var hi6 = true
var hi1 = true
var hi = true
var movement_opp = RandomNumberGenerator.new()
signal night_over()
var amount = 1
var check = true
var check2 = true
var hey = -1
var check3 = true
var foxi = RandomNumberGenerator.new()
var lip = true
var bleh = true
var chica = RandomNumberGenerator.new()
var chealy = true
var found = RandomNumberGenerator.new()


# Called when the node enters the scene tree for the first time.
func _ready():
	hi2 = true
	hi3 = true
	hi4 = true
	hi5 = true
	hi6 = true
	hi1 = true
	hi = true
	self.modulate = Color(1, 1, 1, 1)
	amount = 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var pause = foxi.randf_range(0.83, 16.67)
	if lip == true:
		bleh = true
	if AllGlobalValues.camera_off == true && lip == true:
		lip = false
	if lip == false && AllGlobalValues.camera_off == false && bleh == true:
		bleh = false
		$foxy.set_paused(true)
		await get_tree().create_timer(pause).timeout
		lip = true
		print("worked")
		$foxy.set_paused(false)
	if 0 > AllGlobalValues.bonnie_phase:
		AllGlobalValues.bonnie_phase = 0
	if AllGlobalValues.bonnie_phase > 7:
		AllGlobalValues.bonnie_phase = 7
	if AllGlobalValues.full == 0:
		self.modulate = Color(1, 1, 1, 0)
	if AllGlobalValues.night_timer == 1:
		self.text = "1AM"
	if AllGlobalValues.night_timer == 2:
		self.text = "2AM"
		if AllGlobalValues.bonnie_level != 20 && hi == true:
			AllGlobalValues.bonnie_level += 1
			hi = false
	if AllGlobalValues.night_timer == 3:
		self.text = "3AM"
		if AllGlobalValues.bonnie_level != 20 && hi1 == true:
			AllGlobalValues.bonnie_level += 1
			hi1 = false
		if AllGlobalValues.chica_level != 20 && hi2 == true:
			AllGlobalValues.chica_level += 1
			hi2 = false
		if AllGlobalValues.foxy_level != 20 && hi3 == true:
			AllGlobalValues.foxy_level += 1
			hi3 = false
	if AllGlobalValues.night_timer == 4:
		self.text = "4AM"
		if AllGlobalValues.bonnie_level != 20 && hi4 == true:
			AllGlobalValues.bonnie_level += 1
			hi4 = false
		if AllGlobalValues.chica_level != 20 && hi5 == true:
			AllGlobalValues.chica_level += 1
			hi5 = false
		if AllGlobalValues.foxy_level != 20 && hi6 == true:
			AllGlobalValues.foxy_level += 1
			hi6 = false
	if AllGlobalValues.night_timer == 5:
		self.text = "5AM"
	if AllGlobalValues.night_timer == 6:
		self.text = "6AM"
		emit_signal("night_over")
		AllGlobalValues.night_timer = 1
		get_tree().change_scene_to_file("res://6am_animation.tscn")


func _on_night_timeout():
	AllGlobalValues.night_timer += amount

func _on_control_time_over():
	$night.set_paused(true)


func _on_foxy_timeout():
	print("timer_done")
	var number = movement_opp.randi_range(0, 20)
	if AllGlobalValues.foxy_level >= number && check == true && 2 >= AllGlobalValues.foxy_phase:
		AllGlobalValues.foxy_phase += 1
	elif check == true && AllGlobalValues.foxy_phase == 3:
		return

func _on_camera_flip_prompt_triggered():
	check = false


func _on_camera_flip_prompt_triggered_2():
	check = true


func _on_control_2_death_static():
	$foxy.start()
	$foxy.set_paused(true)
	$bonnie.start()
	$bonnie.set_paused(true)
	self.set_visible(false)


func _on_bonnie_timeout():
	var number = movement_opp.randi_range(0, 20)
	var pos = bonnie_position.randi_range(0, 5)
	var heyu = where.randi_range(1, 3)
	if AllGlobalValues.bonnie_phase == 0 && AllGlobalValues.bonnie_level >= number:
		emit_signal("flash_on")
		print("reset")
		AllGlobalValues.bonnie_phase += heyu
		return
	if AllGlobalValues.bonnie_level >= number && check2 == true && AllGlobalValues.bonnie_phase >= 1 && AllGlobalValues.bonnie_phase <= 6:
		emit_signal("flash_on")
		if pos <= 4:
			print("forward")
			AllGlobalValues.bonnie_phase += heyu
		if pos == 5:
			print("backward")
			AllGlobalValues.bonnie_phase -= heyu
			return
	if AllGlobalValues.bonnie_phase >= 7 && check3 == true:
		emit_signal("flash_on")
		print("in office")
		check3 = false
		return
	if AllGlobalValues.bonnie_level >= number && check3 == false && AllGlobalValues.is_left_door_on == true:
		if pos <= 4:
			emit_signal("flash_on")
			print("backward")
			AllGlobalValues.bonnie_phase = 0
			check3 = true
		if pos == 5:
			print("stay")
			AllGlobalValues.bonnie_phase -= 0
	if AllGlobalValues.bonnie_level >= number && check3 == false && AllGlobalValues.is_left_door_on == false:
		emit_signal("lock_door")


func _on_chica_timeout():
	print(AllGlobalValues.chica_phase)
	print(AllGlobalValues.righty)
	var founds = found.randi_range(1, 2)
	var chica_number = chica.randi_range(0, 20)
	if 5 >= AllGlobalValues.chica_phase && AllGlobalValues.chica_level >= chica_number:
		AllGlobalValues.camera_flash = true
		AllGlobalValues.chica_phase += 1
		print("chica_moves")
	if AllGlobalValues.chica_phase == 7 && chealy == true:
		emit_signal("in_office")
		chealy = false
		return
	if AllGlobalValues.chica_level >= chica_number && AllGlobalValues.chica_phase == 7 && chealy == false && AllGlobalValues.righty == true:
		if founds == 1:
			chealy = true
			AllGlobalValues.chica_phase = 0
			return
		elif founds == 2:
			chealy = true
			AllGlobalValues.chica_phase = 1
			return
	if AllGlobalValues.chica_level >= chica_number && AllGlobalValues.chica_phase == 7 && chealy == false && AllGlobalValues.righty == false:
		AllGlobalValues.chica_phase = 8
		emit_signal("lock_chica")
		return
		
		
		
		
		

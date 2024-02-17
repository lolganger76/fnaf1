extends Control

signal lose_power()
signal death_static()
signal close_cam()
var check = true
var check2 = true
var check3 = false
var check4 = true
var check5 = true
var check6 = true
var rand = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	$foxy_timah.set_paused(true)
	check = true
	check2 = true
	check5 = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.camera_off == false:
		AllGlobalValues.check = true
	if AllGlobalValues.foxy_check == false && AllGlobalValues.foxy_phase != 3:
		check5 = true
	if $running_noise.is_playing():
		await get_tree().create_timer(1.5).timeout
		AllGlobalValues.hide = true
	elif $running_noise.is_playing() == false:
		AllGlobalValues.hide = false
	if AllGlobalValues.foxy_check == true:
		$foxy_timah.start()
		$foxy_timah.set_paused(true)
		AllGlobalValues.foxy_phase = 0
		AllGlobalValues.foxy_check = false
		$running_noise.play()
		await get_tree().create_timer(2.57).timeout
		if $Control/main_office/left_door/button_panel_left/close_left_door.button_pressed == true:
			var number = rand.randi_range(0, 1)
			AllGlobalValues.foxy_phase = number
			$foxy_knocking.play()
			emit_signal("lose_power")
		if $Control/main_office/left_door/button_panel_left/close_left_door.button_pressed == false && check == true:
			if AllGlobalValues.camera_off == true:
				emit_signal("close_cam")
			AllGlobalValues.hide = false
			$Control/main_office/left_light_on.modulate = Color(1, 1, 1, 0)
			$Control/main_office/left_door.modulate = Color(1, 1, 1, 0)
			$foxy_jumpscare.play("jumpscare")
			$Control/lights_out_jumpscare.play()
			await get_tree().create_timer(2.4).timeout
			$Control/lights_out_jumpscare.stop()
			emit_signal("death_static")
			$Control/main_office.set_visible(false)
			check = false
	if $foxy_knocking.is_playing() && $Control/main_office/left_door/button_panel_left/close_left_door.button_pressed == false && check == true: 
					check = false
					AllGlobalValues.hide = false
					$foxy_knocking.stop()
					$foxy_jumpscare.play("jumpscare")
					$Control/lights_out_jumpscare.play()
					$Control/main_office/left_light_on.modulate = Color(1, 1, 1, 0)
					$Control/main_office/left_door.modulate = Color(1, 1, 1, 0)
					await get_tree().create_timer(2.4).timeout
					$Control/lights_out_jumpscare.stop()
					$Control/main_office.set_visible(false)
					emit_signal("death_static")
	if AllGlobalValues.foxy_check == false && AllGlobalValues.foxy_phase == 3 && check5 == true:
		check5 = false
		$foxy_timah.start()
		$foxy_timah.set_paused(false)

func _on_left_light_on_ded():
	if check6 == true:
		check6 = false
		$Control/main_office/fan.set_visible(false)
		$Control/main_office/left_light_on.set_visible(false)
		$Control/main_office/right_light_on.set_visible(false)
		$Control/main_office/left_light_on.modulate = Color(1, 1, 1, 0)
		$Control/main_office/left_door.modulate = Color(1, 1, 1, 0)
		$bonnie_jumpscare.play("jumpscare")
		$Control/lights_out_jumpscare.play()
		await get_tree().create_timer(0.8).timeout
		$Control/lights_out_jumpscare.stop()
		emit_signal("death_static")
		$Control/main_office.set_visible(false)
		check = false


func _on_night_timer_flash_on():
	AllGlobalValues.camera_flash = true
	await get_tree().create_timer(1).timeout
	AllGlobalValues.camera_flash = false


func _on_foxy_timah_timeout():
	AllGlobalValues.foxy_phase = 0
	if $Control/main_office/left_door/button_panel_left/close_left_door.button_pressed == true:
		var number = rand.randi_range(0, 1)
		AllGlobalValues.foxy_phase = number
		$foxy_knocking.play()
		emit_signal("lose_power")
		check5 = true
	if $Control/main_office/left_door/button_panel_left/close_left_door.button_pressed == false && check4 == true:
		if AllGlobalValues.camera_off == true:
			emit_signal("close_cam")
		AllGlobalValues.hide = false
		$Control/main_office/left_light_on.modulate = Color(1, 1, 1, 0)
		$Control/main_office/left_door.modulate = Color(1, 1, 1, 0)
		$foxy_jumpscare.play("jumpscare")
		$Control/lights_out_jumpscare.play()
		await get_tree().create_timer(2.4).timeout
		$Control/lights_out_jumpscare.stop()
		emit_signal("death_static")
		$Control/main_office.set_visible(false)
		check4 = false
	if $foxy_knocking.is_playing() && $Control/main_office/left_door/button_panel_left/close_left_door.button_pressed == false && check4 == true: 
			check4 = false
			AllGlobalValues.hide = false
			$foxy_knocking.stop()
			$foxy_jumpscare.play("jumpscare")
			$Control/lights_out_jumpscare.play()
			$Control/main_office/left_light_on.modulate = Color(1, 1, 1, 0)
			$Control/main_office/left_door.modulate = Color(1, 1, 1, 0)
			await get_tree().create_timer(2.4).timeout
			$Control/lights_out_jumpscare.stop()
			$Control/main_office.set_visible(false)
			emit_signal("death_static")


func _on_right_door_jumpscare():
	await get_tree().create_timer(0.1).timeout
	if check6 == true:
		check6 = false
		$Control/main_office/fan.set_visible(false)
		$Control/main_office/left_light_on.set_visible(false)
		$Control/main_office/right_light_on.set_visible(false)
		$Control/main_office/left_light_on.modulate = Color(1, 1, 1, 0)
		$Control/main_office/left_door.modulate = Color(1, 1, 1, 0)
		$Control/main_office/right_door/chica_jumpscare.play("chica_jumpscare")
		$Control/lights_out_jumpscare.play()
		await get_tree().create_timer(0.6).timeout
		$Control/lights_out_jumpscare.stop()
		emit_signal("death_static")
		$Control/main_office.set_visible(false)
		check = false

extends Control
signal cam_on()

const wait_time = 0.05
var hi4 = false
var check3 = false
var check2 = false
var section1 = false
var section2 = false
var section3 = false
var section4 = false
var section5 = false
var section6 = false
var section7 = false
var section8 = false
var toss = RandomNumberGenerator.new()

var length_of_time = RandomNumberGenerator.new()
var lights_out = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/LIGHTS_OUT/304.png")
var lights_out1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/LIGHTS_OUT/305.png")
var lights_out2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/1-MAIN_TEXT/Screenshot 2023-03-24 161018.png")
@onready var scene2 = preload("res://camera_view.tscn")

	# Instance and add scenes to the main scene
@onready var camera = scene2.instantiate()

var check = true

# Called when the node enters the scene tree for the first time.
func _ready():
	$light_out.set_paused(true)
	$light_out1.set_paused(true)
	$light_out2.set_paused(true)
	$light_out3.set_paused(true)
	$music_box1.set_paused(true)
	$music_box2.set_paused(true)
	$music_box3.set_paused(true)
	$music_box4.set_paused(true)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.almost_complete == true && check3 == false && AllGlobalValues.music_box_complete == false:
		$final_song.play()
		$lights_out.stop()
		$music_box1.set_paused(false)
		check3 = true
	if AllGlobalValues.almost_complete == true && AllGlobalValues.music_box_complete == false:	
		var chosen_length = length_of_time.randi_range(1, 2)
		$main_office.set_texture(lights_out1)
		await get_tree().create_timer(chosen_length).timeout
		$main_office.set_texture(lights_out)
	if AllGlobalValues.music_box_complete == true && hi4 == false:
		$final_song.stop()
		$light_flickering.play()
		await get_tree().create_timer(wait_time).timeout
		$light_flickering.stop()
		await get_tree().create_timer(wait_time).timeout
		$light_flickering.play()
		await get_tree().create_timer(wait_time).timeout
		$light_flickering.stop()
		hi4 = true
	if AllGlobalValues.full == 0:
		$light_out.set_paused(false)
		section1 = true
		AllGlobalValues.camera_off = false
		remove_child(camera)
		$main_office.set_visible(true)
		$main_office.set_texture(lights_out)
		$main_office/fan.set_visible(false)
		$main_office/left_light_on.set_visible(false)
		$main_office/right_light_on.set_visible(false)
		$main_office/left_door/button_panel_left.set_visible(false)
		$main_office/right_door/button_panel_right.set_visible(false)
	if AllGlobalValues.full == 0 && check == true && AllGlobalValues.almost_complete == false:
		$lights_out.play()
		check = false
	while AllGlobalValues.full == 0:
		await get_tree().create_timer(0.05).timeout
		$main_office/fan_buzzing.stop()
		$main_office/left_light_on/light_sound.stop()
		$main_office/right_light_on/light_sound2.stop()



func _on_camera_animation_check():
	add_child(camera)
	$main_office.set_visible(false)
	AllGlobalValues.camera_off = true


func _on_camera_animation_check_2():
	remove_child(camera)
	$main_office.set_visible(true)
	AllGlobalValues.camera_off = false


func _on_light_out_timeout():
	var choosen = toss.randi_range(1, 10)
	if choosen == 1 && section2 == false || choosen == 2 && section2 == false:
		AllGlobalValues.almost_complete = true
		$light_out.stop()
	elif choosen > 3:
		section2 = true
		section1 = false
		$light_out1.set_paused(false)
		$light_out.stop()


func _on_light_out_1_timeout():
	var choosen = toss.randi_range(1, 10)
	if choosen == 1 && section2 == true || choosen == 2 && section2 == true:
		AllGlobalValues.almost_complete = true
		$light_out1.stop()
	elif choosen > 3:
		section3 = true
		section2 = false
		$light_out1.stop()
		$light_out2.set_paused(false)


func _on_light_out_2_timeout():
	var choosen = toss.randi_range(1, 10)
	if choosen == 1 && section3 == true || choosen == 2 && section3 == true:
		AllGlobalValues.almost_complete = true
		$light_out2.stop()
	elif choosen > 3:
		section4 = true
		section3 = false
		$light_out2.stop()
		$light_out3.set_paused(false)


func _on_light_out_3_timeout():
	if section4 == true:
		AllGlobalValues.almost_complete = true
		$light_out3.stop()
		section4 = false

func _on_music_box_1_timeout():
	var choosen = toss.randi_range(1, 10)
	if choosen == 1 && section5 == false || choosen == 2 && section5 == false:
		AllGlobalValues.music_box_complete = true
		$music_box1.stop()
	elif choosen > 3:
		section6 = true
		section5 = true
		$music_box2.set_paused(false)
		$music_box1.stop()


func _on_music_box_2_timeout():
	var choosen = toss.randi_range(1, 10)
	if choosen == 1 && section6 == true || choosen == 2 && section6 == true:
		AllGlobalValues.music_box_complete = true
		$music_box2.stop()
	elif choosen > 3:
		section7 = true
		section6 = false
		$music_box3.set_paused(false)
		$music_box2.stop()


func _on_music_box_3_timeout():
	var choosen = toss.randi_range(1, 10)
	if choosen == 1 && section7 == true || choosen == 2 && section7 == true:
		AllGlobalValues.music_box_complete = true
		$music_box3.stop()
	elif choosen > 3:
		section8 = true
		section7 = false
		$music_box4.set_paused(false)
		$music_box3.stop()


func _on_music_box_4_timeout():
	if section8 == true:
		AllGlobalValues.music_box_complete = true
		$music_box4.stop()
		section8 = false

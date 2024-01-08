extends Control
signal cam_on()

signal time_over()
var preload_menu = preload("res://node_2d.tscn")
const wait_time3 = 0.1
const wait_time2 = 0.02
const wait_time = 0.03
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

var bar1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/8.png")
var bar2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/10.png")
var bar3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/22.png")
var static1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/1.png")
var static2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/2.png")
var static3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/3.png")
var static4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/4.png")
var static5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/5.png")
var static6 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/6.png")
var static7 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/7.png")
var static8 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/8.png")
var length_of_time = RandomNumberGenerator.new()
var lights_out = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/LIGHTS_OUT/304.png")
var lights_out1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/LIGHTS_OUT/305.png")
var lights_out2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/1-MAIN_TEXT/Screenshot 2023-03-24 161018.png")
var lights_out_jumpscare1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/LIGHTS_OUT/326.png")
var lights_out_jumpscare2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/1.png")
var lights_out_jumpscare3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/2.png")
var lights_out_jumpscare4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/3.png")
var lights_out_jumpscare5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/4.png")
var lights_out_jumpscare6 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/5.png")
var lights_out_jumpscare7 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/6.png")
var lights_out_jumpscare8 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/7.png")
var lights_out_jumpscare9 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/8.png")
var lights_out_jumpscare10 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/9.png")
var lights_out_jumpscare11 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/10.png")
var lights_out_jumpscare12 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/11.png")
var lights_out_jumpscare13 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/12.png")
var lights_out_jumpscare14 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/13.png")
var lights_out_jumpscare15 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/14.png")
var lights_out_jumpscare16 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/15.png")
var lights_out_jumpscare17 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/16.png")
var lights_out_jumpscare18 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/17.png")
var lights_out_jumpscare19 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/18.png")
var lights_out_jumpscare20 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/19.png")
var lights_out_jumpscare21 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/JUMPSCARES/1-FREDDY_LIGHTS_OUT/20.png")
var check7 = false
var check8 = false
@onready var scene2 = preload("res://camera_view.tscn")

@onready var statics = get_node(".")
	# Instance and add scenes to the main scene
@onready var camera = scene2.instantiate()

var check = true
var check5 = false
# Called when the node enters the scene tree for the first time.
func _ready():
	AllGlobalValues.night_timer = 0
	AllGlobalValues.usage_amount = 1
	AllGlobalValues.full = 100
	$black_screen.modulate = Color(1, 1, 1, 1)
	$bars.modulate = Color(1, 1, 1, 0)
	AllGlobalValues.static_part = false
	AllGlobalValues.camera_off = false
	AllGlobalValues.music_box_complete = false
	AllGlobalValues.almost_complete = false
	AllGlobalValues.is_right_light_on = false
	AllGlobalValues.is_right_light_on2 = false
	AllGlobalValues.is_left_light_on = false
	AllGlobalValues.is_left_light_on2 = false
	$main_office.modulate = Color(1, 1, 1, 1)
	$light_out.set_paused(true)
	$light_out1.set_paused(true)
	$light_out2.set_paused(true)
	$light_out3.set_paused(true)
	$music_box1.set_paused(true)
	$music_box2.set_paused(true)
	$music_box3.set_paused(true)
	$music_box4.set_paused(true)
	$final_segment.set_paused(true)
	$static2.set_paused(true)
	$activate_animation.set_paused(true)
	$main_office/freddy_nose.disabled = false
	$main_office/fan_buzzing.volume_db = -13.63


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if check8 == true:
		get_tree().change_scene_to_file("res://node_2d.tscn")
	if check7 == true:
		$activate_animation.set_paused(false)
		check7 = false
	if AllGlobalValues.static_part == true && check5 == false:
		$static.play()
		check5 = true
	if AllGlobalValues.static_part == true:
		$static2.set_paused(false)
		await get_tree().create_timer(10).timeout
		AllGlobalValues.static_part = false
		check7 = true
	if AllGlobalValues.static_part == true:
		$bars.modulate = Color(1, 1, 1, 1)
		$bars.set_texture(bar1)
		await get_tree().create_timer(0.1).timeout
		$bars.set_texture(bar2)
		await get_tree().create_timer(0.1).timeout
		$bars.set_texture(bar3)
		await get_tree().create_timer(0.1).timeout
		$bars.modulate = Color(1, 1, 1, 0)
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
		$black_screen.modulate = Color(0, 0, 0, 1)
		$main_office.modulate = Color(1, 1, 1, 1)
		await get_tree().create_timer(wait_time).timeout
		$light_flickering.stop()
		$main_office.modulate = Color(1, 1, 1, 0)
		await get_tree().create_timer(wait_time).timeout
		$light_flickering.play()
		$main_office.modulate = Color(1, 1, 1, 1)
		await get_tree().create_timer(wait_time).timeout
		$light_flickering.stop()
		$main_office.modulate = Color(1, 1, 1, 0)
		await get_tree().create_timer(wait_time).timeout
		$light_flickering.play()
		$main_office.modulate = Color(1, 1, 1, 1)
		await get_tree().create_timer(wait_time).timeout
		$light_flickering.stop()
		$main_office.modulate = Color(1, 1, 1, 0)
		await get_tree().create_timer(wait_time).timeout
		$light_flickering.play()
		$main_office.modulate = Color(1, 1, 1, 1)
		await get_tree().create_timer(wait_time).timeout
		$light_flickering.stop()
		$main_office.modulate = Color(1, 1, 1, 0)
		$final_segment.set_paused(false)
		hi4 = true
	if AllGlobalValues.full == 0:
		$main_office/freddy_nose.disabled = true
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
	if AllGlobalValues.full == 0:
		$main_office/fan_buzzing.volume_db = -80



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
	elif choosen > 2:
		section2 = true
		section1 = false
		$light_out1.set_paused(false)
		$light_out.stop()


func _on_light_out_1_timeout():
	var choosen = toss.randi_range(1, 10)
	if choosen == 1 && section2 == true || choosen == 2 && section2 == true:
		AllGlobalValues.almost_complete = true
		$light_out1.stop()
	elif choosen > 2:
		section3 = true
		section2 = false
		$light_out1.stop()
		$light_out2.set_paused(false)


func _on_light_out_2_timeout():
	var choosen = toss.randi_range(1, 10)
	if choosen == 1 && section3 == true || choosen == 2 && section3 == true:
		AllGlobalValues.almost_complete = true
		$light_out2.stop()
	elif choosen > 2:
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
		AllGlobalValues.almost_complete = false
		AllGlobalValues.music_box_complete = true
		$music_box1.stop()
	elif choosen > 2:
		section6 = true
		section5 = true
		$music_box2.set_paused(false)
		$music_box1.stop()


func _on_music_box_2_timeout():
	var choosen = toss.randi_range(1, 10)
	if choosen == 1 && section6 == true || choosen == 2 && section6 == true:
		AllGlobalValues.almost_complete = false
		AllGlobalValues.music_box_complete = true
		$music_box2.stop()
	elif choosen > 2:
		section7 = true
		section6 = false
		$music_box3.set_paused(false)
		$music_box2.stop()


func _on_music_box_3_timeout():
	var choosen = toss.randi_range(1, 10)
	if choosen == 1 && section7 == true || choosen == 2 && section7 == true:
		AllGlobalValues.almost_complete = false
		AllGlobalValues.music_box_complete = true
		$music_box3.stop()
	elif choosen > 2:
		section8 = true
		section7 = false
		$music_box4.set_paused(false)
		$music_box3.stop()


func _on_music_box_4_timeout():
	if section8 == true:
		AllGlobalValues.almost_complete = false
		AllGlobalValues.music_box_complete = true
		$music_box4.stop()
		section8 = false


func _on_final_segment_timeout():
	var choosen = toss.randi_range(1, 10)
	if choosen == 1 || choosen == 2:
		emit_signal("time_over")
		$lights_out_jumpscare.play()
		$black_screen.modulate = Color(1, 1, 1, 1)
		$black_screen.set_texture(lights_out_jumpscare1)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare2)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare3)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare4)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare5)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare6)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare7)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare8)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare9)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare10)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare11)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare12)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare13)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare14)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare15)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare16)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare17)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare18)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare19)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare20)
		await get_tree().create_timer(wait_time2).timeout
		$black_screen.set_texture(lights_out_jumpscare21)
		$lights_out_jumpscare.stop()
		AllGlobalValues.static_part = true
		$final_segment.set_paused(true)



func _on_static_2_timeout():
	while AllGlobalValues.static_part == true:
		$black_screen.set_texture(static1)
		await get_tree().create_timer(wait_time3).timeout
		$black_screen.set_texture(static2)
		await get_tree().create_timer(wait_time3).timeout
		$black_screen.set_texture(static3)
		await get_tree().create_timer(wait_time3).timeout
		$black_screen.set_texture(static4)
		await get_tree().create_timer(wait_time3).timeout
		$black_screen.set_texture(static5)
		await get_tree().create_timer(wait_time3).timeout
		$black_screen.set_texture(static6)
		await get_tree().create_timer(wait_time3).timeout
		$black_screen.set_texture(static7)
		await get_tree().create_timer(wait_time3).timeout
		$black_screen.set_texture(static8)
		await get_tree().create_timer(wait_time3).timeout


func _on_activate_animation_timeout():
		$fading_animation.play("new_animation")
		await get_tree().create_timer(7).timeout
		$static.stop()
		check8 = true


func _on_control_2_death_static():
	AllGlobalValues.static_part = true
	$main_office/left_light_on/light_sound.stop()
	$main_office/right_light_on/light_sound2.stop()
	$main_office/fan_buzzing.volume_db = -200
	$main_office/freddy_nose.set_visible(false)
	AllGlobalValues.foxy_phase = 0
	AllGlobalValues.freddy_phase = 0 
	AllGlobalValues.bonnie_phase = 0
	AllGlobalValues.chica_phase = 0
	AllGlobalValues.foxy_level = 20
	AllGlobalValues.freddy_level = 0
	AllGlobalValues.bonnie_level = 0
	AllGlobalValues.chica_level = 0

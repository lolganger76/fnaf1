extends Sprite2D

var night_save = "user://night.dat"

var load_office = load("res://night112am.tscn")
var game_on = AllGlobalValues.is_game_started
var length_of_pause2 = RandomNumberGenerator.new()
var length_of_pause = RandomNumberGenerator.new()
var time_before_change = RandomNumberGenerator.new()
var time2 = 0
var choose_texture_number = RandomNumberGenerator.new()
var freddy1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/2-MENU_TWITCHING/1.png")
var freddy2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/2-MENU_TWITCHING/2.png")
var freddy3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/2-MENU_TWITCHING/3.png")
var freddy4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/2-MENU_TWITCHING/4.png")
var is_music_on = false
var block_input = 0
const buttonclicklength = 1
var time = 0
var is_escape_pressed = false

@onready var freddy = get_node(".")

# Called when the node enters the scene tree for the first time.
func _ready():
	AllGlobalValues.reset_camera = true
	var load1 = ResourceLoader.load(night_save)
	self.set_visible(true)
	$warning_animation.play("new_animation")
	$AnimationPlayer.play("background for warning animation")
	$freddy_lil_dark.visible = false
	$freddy_very_dark.visible = false
	var color = Color(1.5, 1.5, 1.5)
	modulate = color
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	block_input += delta
	
	if block_input>=5:
		if Input.is_key_pressed(KEY_ESCAPE):
			is_escape_pressed = true
			time += delta
			if time>buttonclicklength:
				get_tree().quit()
		else:
			is_escape_pressed = false
			time = 0	
	
	if block_input>=5 && is_music_on == false:
		$menu_music1.play()
		$menu_music2.play()
		$"disable button".set_visible(false)
		is_music_on = true
		
	




func _on_timer_timeout():
	if AllGlobalValues.is_game_started == false:	
		var choice_of_length2 = length_of_pause2.randf_range(0.22, 0.25)
		var choice_of_length = length_of_pause.randf_range(0.1, 0.15)
		var choose_texture = choose_texture_number.randi_range(2, 6)
		if choose_texture < 2:
			freddy.set_texture(freddy2)
			await get_tree().create_timer(choice_of_length).timeout
			freddy.set_texture(freddy1)
			print("1")
		elif choose_texture == 3:
			freddy.set_texture(freddy3)
			await get_tree().create_timer(choice_of_length).timeout
			freddy.set_texture(freddy1)
			print("2")
		elif choose_texture == 4:
			freddy.set_texture(freddy4)
			await get_tree().create_timer(choice_of_length).timeout
			freddy.set_texture(freddy1)
			print("3")
		elif choose_texture == 5:
			$freddy_lil_dark.visible = true
			await get_tree().create_timer(choice_of_length2).timeout
			$freddy_lil_dark.visible = false
			print("4")
		elif choose_texture == 6:
			$freddy_very_dark.visible = true
			await get_tree().create_timer(choice_of_length2).timeout
			$freddy_very_dark.visible = false
			print("5")



	


func _on_new_game_button_pressed():
	AllGlobalValues.is_game_started = true
	$New_game_button/lil_arrows.set_visible(true)
	$freddy_lil_dark.set_visible(false)
	$freddy_very_dark.set_visible(false)
	$"disable button".set_visible(true)
	$cutscene.play("Starting_cutscene")
	await get_tree().create_timer(10).timeout
	$menu_music1.stop()
	$menu_music2.stop()
	



func _on_continue_button_pressed():
	get_tree().change_scene_to_file("res://night112am.tscn")




func _on_button_pressed():
	$New_game_button/blip_sound.play()
	get_tree().change_scene_to_file("res://night112am.tscn")

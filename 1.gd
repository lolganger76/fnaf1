extends Sprite2D

var is_choosing_over = false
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
	$warning_animation.play("new_animation")
	$AnimationPlayer.play("background for warning animation")
	
	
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
		is_music_on = true
	
	var choose_texture = choose_texture_number.randi_range(2, 4)
	if choose_texture < 2 && is_choosing_over == false:
		freddy.set_texture(freddy2)
		time2 = 0
		time2 += delta
		var chosen_number = time_before_change.randf_range(0, 1)
		if time2>chosen_number:
			freddy.set_texture(freddy1)
			print("worked")
			is_choosing_over = true
	elif choose_texture == 3 && is_choosing_over == false:
		freddy.set_texture(freddy3)
		time2 = 0
		time2 += delta
		var chosen_number = time_before_change.randf_range(0, 1)
		if time2>chosen_number:
			freddy.set_texture(freddy1)
			print("worked")
			is_choosing_over = true
	elif choose_texture == 4 && is_choosing_over == false:
		freddy.set_texture(freddy4)
		time2 = 0
		time2 += delta
		var chosen_number = time_before_change.randf_range(0, 1)
		if time2>chosen_number:
			freddy.set_texture(freddy1)
			print("chosen_number")
			is_choosing_over = true



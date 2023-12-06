extends Sprite2D

var night_save = "user://night.dat"

const wait_time = 0.06

var static8 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/1-MAIN_TEXT/Screenshot 2023-03-24 161018.png")
var static7 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/7.png")
var static1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/1.png")
var static2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/2.png")
var static3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/3.png")
var static4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/4.png")
var static5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/5.png")
var static6 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/6.png")

@onready var statics = get_node(".")

var is_escape_pressed = false
var block_input = 0
var time = 0
var buttonclicklength = 1


# Called when the node enters the scene tree for the first time.
func _ready():
	var load1 = ResourceLoader.load(night_save)
	$blip_noise.play()
	var color = Color(1, 1, 1)
	color.a = 1
	modulate = color
	statics.set_texture(static1)
	await get_tree().create_timer(wait_time).timeout
	statics.set_texture(static2)
	await get_tree().create_timer(wait_time).timeout
	statics.set_texture(static3)
	await get_tree().create_timer(wait_time).timeout
	statics.set_texture(static4)
	await get_tree().create_timer(wait_time).timeout
	statics.set_texture(static5)
	await get_tree().create_timer(wait_time).timeout
	statics.set_texture(static6)
	await get_tree().create_timer(wait_time).timeout
	statics.set_texture(static7)
	color = Color(0, 0, 0)
	color.a = 1
	modulate = color
	$AnimationPlayer.play("12am")
	await get_tree().create_timer(8).timeout
	self.set_visible(false)
	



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

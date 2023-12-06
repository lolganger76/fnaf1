extends Sprite2D

var brightness_choose = RandomNumberGenerator.new()
var hi = true
const wait_time = 0.1
var static1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/1.png")
var static2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/2.png")
var static3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/3.png")
var static4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/4.png")
var static5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/5.png")
var static6 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/6.png")
var static7 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/7.png")
var static8 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/0-STATIC/8.png")

@onready var statics = get_node(".")



# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_brightness_timeout():
	if AllGlobalValues.is_game_started == false:
		var chosen_brightness = brightness_choose.randf_range(0.1, 0.2)
		var color = Color(2, 2, 2)
		color.a = chosen_brightness
		modulate = color


func _on_animation_timeout():
	if hi == true && AllGlobalValues.camera_off == true && self.texture == null || hi == true && AllGlobalValues.camera_off == true && self.texture == static8:
		statics.set_texture(static1)
		return
	if hi == true && AllGlobalValues.camera_off == true && self.texture == static1:
		statics.set_texture(static2)
		return
	if hi == true && AllGlobalValues.camera_off == true && self.texture == static2:
		statics.set_texture(static3)
		return
	if hi == true && AllGlobalValues.camera_off == true && self.texture == static3:
		statics.set_texture(static4)
		return
	if hi == true && AllGlobalValues.camera_off == true && self.texture == static4:
		statics.set_texture(static5)
		return
	if hi == true && AllGlobalValues.camera_off == true && self.texture == static5:
		statics.set_texture(static6)
		return
	if hi == true && AllGlobalValues.camera_off == true && self.texture == static6:
		statics.set_texture(static7)
		return
	if hi == true && AllGlobalValues.camera_off == true && self.texture == static7:
		statics.set_texture(static8)
		return

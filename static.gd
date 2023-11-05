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



var game_on = AllGlobalValues.is_game_started


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.is_game_started == true:
		return
	


func _on_timer_timeout():
	while hi == true && AllGlobalValues.is_game_started == false:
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
		await get_tree().create_timer(wait_time).timeout
		statics.set_texture(static8)
		await get_tree().create_timer(wait_time).timeout

	


func _on_second_last_timer_timeout():
	if AllGlobalValues.is_game_started == false:
		var chosen_brightness = brightness_choose.randf_range(0.2, 0.4)
		var color = Color(2, 2, 2)
		color.a = chosen_brightness
		print(chosen_brightness)
		modulate = color
		

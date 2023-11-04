extends Sprite2D


var game_on = AllGlobalValues.is_game_started
var timer_value = RandomNumberGenerator.new()
var choose_wait_time = RandomNumberGenerator.new()
var choose_bar = RandomNumberGenerator.new()
var bar1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/1.png")
var bar2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/2.png")
var bar3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/3.png")
var bar4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/4.png")
var bar5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/5.png")
var bar7 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/6.png")
var bar8 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/WHITE_BARS/7.png")


@onready var bar = get_node(".")

# Called when the node enters the scene tree for the first time.
func _ready():
	var timer_time = timer_value.randi_range(3, 5)
	$third_timer.wait_time = timer_time
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_timer_timeout():
	if AllGlobalValues.is_game_started == false:
		$third_timer.wait_time = 0.7
		var chosen_bar = choose_bar.randi_range(1, 7)
		var wait_time = choose_wait_time.randf_range(0.15, 0.25)
		if chosen_bar == 2:
			bar.set_texture(bar1)
			await get_tree().create_timer(wait_time).timeout
			bar.set_texture(null)
		elif chosen_bar == 3:
			bar.set_texture(bar2)
			await get_tree().create_timer(wait_time).timeout
			bar.set_texture(null)
		elif chosen_bar == 5:
			bar.set_texture(bar3)
			await get_tree().create_timer(wait_time).timeout
			bar.set_texture(null)
		elif chosen_bar == 4:
			bar.set_texture(bar5)
			await get_tree().create_timer(wait_time).timeout
			bar.set_texture(null)
		elif chosen_bar == 1:
			bar.set_texture(bar5)
			await get_tree().create_timer(wait_time).timeout
			bar.set_texture(null)
		elif chosen_bar == 7:
			bar.set_texture(bar7)
			await get_tree().create_timer(wait_time).timeout
			bar.set_texture(null)
		elif chosen_bar == 6:
			bar.set_texture(bar8)
			await get_tree().create_timer(wait_time).timeout
			bar.set_texture(null)

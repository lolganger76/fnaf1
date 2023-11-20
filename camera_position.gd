extends Control
signal cam_on()

var lights_out = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/LIGHTS_OUT/304.png")
@onready var scene2 = preload("res://camera_view.tscn")

	# Instance and add scenes to the main scene
@onready var camera = scene2.instantiate()


# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.full == 0:
		AllGlobalValues.camera_off = false
		remove_child(camera)
		$main_office.set_texture(lights_out)
		$main_office/fan.set_visible(false)
		$main_office/left_light_on.set_visible(false)
		$main_office/right_light_on.set_visible(false)
		$main_office/left_door/button_panel_left.set_visible(false)
		$main_office/right_door/button_panel_right.set_visible(false)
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

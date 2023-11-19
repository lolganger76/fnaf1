extends Control
signal cam_on()


@onready var scene2 = preload("res://camera_view.tscn")

	# Instance and add scenes to the main scene

@onready var camera = scene2.instantiate()


# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass





func _on_camera_animation_check():
	add_child(camera)
	$main_office.set_visible(false)
	AllGlobalValues.camera_off = true


func _on_camera_animation_check_2():
	remove_child(camera)
	$main_office.set_visible(true)
	AllGlobalValues.camera_off = false

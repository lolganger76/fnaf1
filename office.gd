extends Node2D

signal cam_on()


@onready var scene2 = preload("res://camera_view.tscn")

	# Instance and add scenes to the main scene




# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass





func _on_camera_animation_check():
	var camera = scene2.instantiate()
	add_child(camera)
	$main_office.set_visible(false)

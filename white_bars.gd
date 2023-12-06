extends Sprite2D

var check = false
var check1 = false
var check2 = false
var check3 = false

var bar1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/6.png")
var bar2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/9.png")
var bar3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/10.png")

@onready var bar = get_node(".")


# Called when the node enters the scene tree for the first time.
func _ready():
	self.modulate = Color(1, 1, 1, 0)
	$bar.set_paused(true)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_cam_1a_pressed():
	$bar.set_paused(false)


func _on_bar_timeout():
	if check1 == false:
		self.modulate = Color(1, 1, 1, 1)
		bar.set_texture(bar1)
		check1 = true
		return
	if check1 == true && check2 == false:
		bar.set_texture(bar2)
		check2 = true
		return
	if check1 == true && check2 == true && check3 == false:
		bar.set_texture(bar3)
		check2 = false
		check1 = false
		self.modulate = Color(1, 1, 1, 0)
		$bar.set_paused(true)
		return

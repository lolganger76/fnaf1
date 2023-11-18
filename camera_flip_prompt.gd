extends Sprite2D


const wait_time = 0.1

var frame1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/1.png")
var frame2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/2.png")
var frame3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/3.png")
var frame4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/4.png")
var frame5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/5.png")
var frame6 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/6.png")
var frame7 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/7.png")
var frame8 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/8.png")
var frame9 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/9.png")
var frame10 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/10.png")
var frame11 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/MONITOR_ANIMATION/11.png")

@onready var frame = get_node(".")
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if self.is_hovered():
		frame.set_texture(frame1)
		await get_tree().create_timer(wait_time).timeout
		

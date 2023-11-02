extends Sprite2D




var bar1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/4.png")
var bar2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/6.png")
var bar3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/8.png")
var bar4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/9.png")
var bar5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/10.png")
var bar6 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/11.png")
var bar7 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/21.png")
var bar8 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/22.png")
var bar9 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/OTHER_THINGS/25.png")

@onready var bar = get_node(".")

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_timer_timeout():
	$third_timer.wait_time = 0.7

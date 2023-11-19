extends Sprite2D


var usage1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/OTHER/USAGE_BAR/1.png")
var usage2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/OTHER/USAGE_BAR/2.png")
var usage3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/OTHER/USAGE_BAR/3.png")
var usage4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/OTHER/USAGE_BAR/4.png")
var usage5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/OTHER/USAGE_BAR/5.png")

@onready var usage = get_node(".")


var usage_amount = 1

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	print(usage_amount)
	if usage_amount == 1:
		usage.set_texture(usage1)
	if usage_amount == 2:
		usage.set_texture(usage2)
	if usage_amount == 3:
		usage.set_texture(usage3)
	if usage_amount == 4:
		usage.set_texture(usage4)
	if usage_amount == 5:
		usage.set_texture(usage5)


func _on_right_door_right_door_on():
	usage_amount += 0.5


func _on_right_door_right_door_off():
	usage_amount -= 0.5

extends Sprite2D

var number = 5
var check4 = true
var check3 = true
var check2 = true
var check = true
var usage1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/OTHER/USAGE_BAR/1.png")
var usage2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/OTHER/USAGE_BAR/2.png")
var usage3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/OTHER/USAGE_BAR/3.png")
var usage4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/OTHER/USAGE_BAR/4.png")
var usage5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/OTHER/USAGE_BAR/5.png")

@onready var usage = get_node(".")




# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.usage_amount == 1:
		usage.set_texture(usage1)
	if AllGlobalValues.usage_amount == 2:
		usage.set_texture(usage2)
	if AllGlobalValues.usage_amount == 3:
		usage.set_texture(usage3)
	if AllGlobalValues.usage_amount == 4:
		usage.set_texture(usage4)
	if AllGlobalValues.usage_amount == 5:
		usage.set_texture(usage5)


func _on_right_door_right_door_on():
	AllGlobalValues.usage_amount += 0.5


func _on_right_door_right_door_off():
	AllGlobalValues.usage_amount -= 0.5


func _on_left_door_left_door_on():
	AllGlobalValues.usage_amount += 0.5


func _on_left_door_left_door_off():
	AllGlobalValues.usage_amount -= 0.5


func _on_left_light_on_left_light_on():
	if check == true:
		AllGlobalValues.usage_amount += 1
		check = false


func _on_left_light_on_left_light_off():
	if check == false:
		AllGlobalValues.usage_amount -= 1
		check = true


func _on_right_light_on_right_light_on():
	if check2 == true:
		AllGlobalValues.usage_amount += 1
		check2 = false


func _on_right_light_on_right_light_off():
	if check2 == false:
		AllGlobalValues.usage_amount -= 1
		check2 = true


func _on_camera_flip_prompt_triggered():
	if check3 == true:
		AllGlobalValues.usage_amount += 1
		check3 = false


func _on_camera_flip_prompt_triggered_2():
	if check3 == false:
		AllGlobalValues.usage_amount -= 1
		check3 = true


func _on_control_2_lose_power():
	pass


func _on_control_2_death_static():
	check4 = true

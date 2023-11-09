extends Sprite2D
signal is_door_closed()
signal is_light_closed()
var right_door_opened = true
var right_light_opened = true

var first_press = false

var lights = true

var door_off = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/1-STOPPED.png")
var door_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/2-DOOR.png")
var lights_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/3-LIGHT.png")
var lights_off = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/1-STOPPED.png")
var both_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/4-BOTH.png")

@onready var panel_color = get_node(".")



# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	print(AllGlobalValues.is_right_light_on2)
	if panel_color.texture == lights_off:
		AllGlobalValues.is_right_light_on2 = false
	if right_door_opened == false && right_light_opened == false:
		panel_color.set_texture(both_on)
	elif $close_right_door.button_pressed == true:
		panel_color.set_texture(door_on)
	elif $open_right_lights.button_pressed == true:
		panel_color.set_texture(lights_on)
	if AllGlobalValues.is_left_light_on2 == true:
		panel_color.set_texture(lights_off)
	if $open_right_lights.button_pressed == true && AllGlobalValues.is_left_light_on2 == true:
		AllGlobalValues.is_left_light_on2 = true
	elif $open_right_lights.button_pressed == false && AllGlobalValues.is_left_light_on2 == true:
		AllGlobalValues.is_left_light_on2 = true
	



func _on_close_right_door_toggled(button_pressed):
	first_press = true
	panel_color.set_texture(door_on)
	right_door_opened = false
	emit_signal("is_door_closed")
	if $close_right_door.button_pressed == false:
		right_door_opened = true
		panel_color.set_texture(door_off)




func _on_open_right_lights_toggled(button_pressed):
		panel_color.set_texture(lights_on)
		right_light_opened = false
		AllGlobalValues.is_right_light_on2 = true
		emit_signal("is_light_closed")
		if $open_right_lights.button_pressed == false:
			right_light_opened = true
			panel_color.set_texture(lights_off)






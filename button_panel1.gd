extends Sprite2D
signal is_door_closed()
signal is_light_closed()
var left_door_opened = true
var left_light_opened = true
var both = false


var door_off = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/1-STOPPED.png")
var door_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/2-DOOR.png")
var lights_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/3-LIGHT.png")
var lights_off = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/1-STOPPED.png")
var both_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/4-BOTH.png")

@onready var panel_color = get_node(".")



# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if left_door_opened == false && left_light_opened == false:
		panel_color.set_texture(both_on)
	elif $close_left_door.button_pressed == true:
		panel_color.set_texture(door_on)
	elif $open_left_lights.button_pressed == true:
		panel_color.set_texture(lights_on)




func _on_close_left_door_toggled(button_pressed):
		panel_color.set_texture(door_on)
		left_door_opened = false
		emit_signal("is_door_closed")
		if $close_left_door.button_pressed == false:
			left_door_opened = true
			panel_color.set_texture(door_off)


func _on_open_left_lights_toggled(button_pressed):
		panel_color.set_texture(lights_on)
		left_light_opened = false
		emit_signal("is_light_closed")
		if $open_left_lights.button_pressed == false:
			left_light_opened = true
			panel_color.set_texture(lights_off)

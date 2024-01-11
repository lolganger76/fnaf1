extends Sprite2D
signal is_door_closed() #signal emitted for later use to detect if door is closed
signal is_light_closed() #signal emitted for later use to detect if lights are closed
var left_door_opened = true
var left_light_opened = true

var first_press = false

var lights = true


var door_off = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/1-STOPPED.png") #these just preloads textures for later use
var door_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/2-DOOR.png")
var lights_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/3-LIGHT.png")
var lights_off = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/1-STOPPED.png")
var both_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/4-BOTH.png")

@onready var panel_color = get_node(".") #this is basically the same concept like how in github you do "git add .", the "." means all



# Called when the node enters the scene tree for the first time.
func _ready():
	$open_left_lights.button_pressed = false
	$close_left_door.button_pressed = false



func _process(delta): #code for making the panel show "on" for both door and lights
	if AllGlobalValues.full > 0:
		if $close_left_door.button_pressed == true:
			panel_color.set_texture(door_on)
		if $close_left_door.button_pressed == false && panel_color.texture == door_on:
			panel_color.set_texture(door_off)
		if $close_left_door.button_pressed == false && panel_color.texture == both_on:
			panel_color.set_texture(lights_on)
		if $open_left_lights.button_pressed == true && AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.is_right_light_on2 == false && panel_color.texture == lights_off:
			panel_color.set_texture(lights_on)
		if $open_left_lights.button_pressed == false && AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.is_right_light_on2 == false && panel_color.texture == lights_off:
			panel_color.set_texture(lights_on)
		elif $open_left_lights.button_pressed == true && panel_color.texture == door_on && AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.is_right_light_on2 == false:
			panel_color.set_texture(both_on)
		elif $open_left_lights.button_pressed == false && panel_color.texture == door_on && AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.is_right_light_on2 == false:
			panel_color.set_texture(both_on)
		if AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.is_left_light_on2 == false && panel_color.texture == lights_on:
			panel_color.set_texture(lights_off)
			$open_left_lights.button_pressed = false
		if AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.is_left_light_on2 == false && panel_color.texture == door_on:
			$open_left_lights.button_pressed = false
			AllGlobalValues.is_right_light_on = true
			AllGlobalValues.is_right_light_on2 = true
			AllGlobalValues.is_left_light_on2 = false
			AllGlobalValues.is_left_light_on = false
		if AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.is_left_light_on2 == false && panel_color.texture == both_on && first_press == true:
			panel_color.set_texture(door_on)
		if $open_left_lights.button_pressed == false && panel_color.texture == both_on:
			panel_color.set_texture(door_on)
			AllGlobalValues.is_left_light_on = false
		if $open_left_lights.button_pressed == false && panel_color.texture == lights_on:
			panel_color.set_texture(lights_on)
		if $open_left_lights.button_pressed == false && panel_color.texture == door_on && AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.is_right_light_on2 == false:
			panel_color.set_texture(both_on)
			AllGlobalValues.is_left_light_on = true
		if $open_left_lights.button_pressed == false && AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.is_right_light_on2 == false && panel_color.texture == lights_on && first_press == false:
			panel_color.set_texture(lights_off)
			AllGlobalValues.is_left_light_on2 = false
		if $open_left_lights.button_pressed == false && AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.is_right_light_on2 == false && panel_color.texture == both_on && first_press == false:
			panel_color.set_texture(door_on)
			AllGlobalValues.is_left_light_on2 = false

func _on_close_left_door_toggled(button_pressed): #makes the button turn green to show door being on 
	left_door_opened = false
	emit_signal("is_door_closed")
	if $close_left_door.button_pressed == false:
		left_door_opened = true





func _on_open_left_lights_toggled(button_pressed): #makes the button white to show lights being on, it also checks if the other light is on as both lights cant be on at the same time
	
	
		first_press = true
		left_light_opened = false
		emit_signal("is_light_closed")
		AllGlobalValues.is_right_light_on = false
		AllGlobalValues.is_right_light_on2 = false
		AllGlobalValues.is_left_light_on2 = true
		AllGlobalValues.is_left_light_on = true
		if $open_left_lights.button_pressed == false:
			first_press = false
			AllGlobalValues.is_left_light_on = true
			AllGlobalValues.is_right_light_on = false
			AllGlobalValues.is_right_light_on2 = false
			AllGlobalValues.is_left_light_on2 = true
			left_light_opened = true
			if $open_left_lights.button_pressed == false && panel_color.texture == lights_off:
				AllGlobalValues.is_left_light_on = false
				AllGlobalValues.is_right_light_on = true
				AllGlobalValues.is_right_light_on2 = true
				AllGlobalValues.is_left_light_on2 = false
			
				




		





func _on_camera_flip_prompt_triggered():
	if panel_color.texture == both_on:
		$open_left_lights.button_pressed = false
		panel_color.set_texture(door_on)
	else:
		$open_left_lights.button_pressed = false
		panel_color.set_texture(lights_off)


func _on_left_door_locked():
	if $close_left_door.button_pressed == true:
		panel_color.set_texture(lights_off)
	if $open_left_lights.button_pressed == true:
		panel_color.set_texture(lights_on)

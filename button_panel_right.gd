extends Sprite2D
signal is_door_closed()
signal is_light_closed()
var right_door_opened = true
var right_light_opened = true

var first_press = false

var light = false

var lights = true

var door_off = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/1-STOPPED.png")
var door_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/2-DOOR.png")
var lights_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/3-LIGHT.png")
var lights_off = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/1-STOPPED.png")
var both_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/4-BOTH.png")

@onready var panel_color = get_node(".")



# Called when the node enters the scene tree for the first time.
func _ready():
	$open_right_lights.button_pressed = false
	$close_right_door.button_pressed = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.full > 0:
		if $close_right_door.button_pressed == true:
			panel_color.set_texture(door_on)
		if $close_right_door.button_pressed == true && $open_right_lights.button_pressed == true:
			panel_color.set_texture(both_on)
		if $open_right_lights.button_pressed == true && AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.is_left_light_on2 == false && panel_color.texture == lights_off && first_press == true:
			panel_color.set_texture(lights_on)
		if $open_right_lights.button_pressed == true && AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.is_left_light_on2 == false && panel_color.texture == door_on && first_press == true:
			panel_color.set_texture(both_on)
		if AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.is_left_light_on2 == false && panel_color.texture == lights_off && first_press == true:
			$open_right_lights.button_pressed = true
		if AllGlobalValues.is_right_light_on == true && AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.is_left_light_on2 == false && panel_color.texture == lights_off && first_press == true:
			$open_right_lights.button_pressed = true
		if $open_right_lights.button_pressed == true && AllGlobalValues.is_left_light_on2 == true:
			$open_right_lights.button_pressed = false
			AllGlobalValues.is_left_light_on2 = true
		if AllGlobalValues.is_left_light_on2 == true && panel_color.texture == lights_on:
			panel_color.set_texture(lights_off)
		if panel_color.texture == lights_off || panel_color.texture == door_on:
			AllGlobalValues.is_right_light_on2 = false
		if AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.is_right_light_on2 == false:
			panel_color.set_texture(lights_off)
			if AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.is_right_light_on2 == false && $close_right_door.button_pressed == true:
				panel_color.set_texture(door_on)
		if $open_right_lights.button_pressed == false && AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.is_left_light_on2 == false && panel_color.texture == lights_on:
			panel_color.set_texture(lights_off)
			first_press = false
			AllGlobalValues.is_right_light_on2 = false
		if $open_right_lights.button_pressed == false && AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.is_left_light_on2 == false && panel_color.texture == door_on:
			panel_color.set_texture(both_on)
			first_press = false
			AllGlobalValues.is_right_light_on2 = false
		if $open_right_lights.button_pressed == false && AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.is_left_light_on2 == false && panel_color.texture == both_on && first_press == true:
			panel_color.set_texture(door_on)
			first_press = false
			AllGlobalValues.is_right_light_on2 = false

func _on_close_right_door_toggled(button_pressed):
	first_press = true
	panel_color.set_texture(door_on)
	right_door_opened = false
	emit_signal("is_door_closed")
	if $close_right_door.button_pressed == false:
		right_door_opened = true
		panel_color.set_texture(door_off)




func _on_open_right_lights_toggled(button_pressed):
		first_press = true
		right_light_opened = false
		emit_signal("is_light_closed")
		AllGlobalValues.is_right_light_on = true
		AllGlobalValues.is_left_light_on2 = false
		AllGlobalValues.is_right_light_on2 = true
		if $open_right_lights.button_pressed == false:
			AllGlobalValues.is_right_light_on = true
			AllGlobalValues.is_left_light_on2 = false
			AllGlobalValues.is_right_light_on2 = true
			right_light_opened = true
		










func _on_camera_flip_prompt_triggered():
	if panel_color.texture == both_on:
		$open_right_lights.button_pressed = false
		panel_color.set_texture(door_on)
	else:
		$open_right_lights.button_pressed = false
		panel_color.set_texture(lights_off)


func _on_right_light_on_disablesa():
	var hi = true
	while hi == true:
		await get_tree().create_timer(0.01).timeout
		panel_color.set_texture(door_off)

extends Sprite2D
signal is_door_closed()
signal is_light_closed()
var right_door_opened = false
var right_light_opened = false

var door_off2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/1-STOPPED.png")
var door_on2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/2-DOOR.png")
var lights_on2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/RIGHT/3.png")
var lights_off2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/1-STOPPED.png")
var both_on2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/RIGHT/4-BOTH.png")

@onready var panel_color2 = get_node(".")



# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass




func _on_open_right_lights_toggled(button_pressed):
	pass


func _on_close_right_door_toggled(button_pressed):
	panel_color2.set_texture(door_on2)
	emit_signal("is_door_closed")
	if $close_right_door.button_pressed == false:
		panel_color2.set_texture(door_off2)
		print("work")

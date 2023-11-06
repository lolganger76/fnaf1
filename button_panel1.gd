extends Sprite2D
signal is_door_closed()
signal is_light_closed()
var left_door_opened = false
var left_light_opened = false

var door_off = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/1-STOPPED.png")
var door_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/2-DOOR.png")
var lights_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/3.png")
var lights_off = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/1-STOPPED.png")
var both_on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/BUTTONS/LEFT/4-BOTH.png")

@onready var panel_color = get_node(".")



# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass




func _on_close_left_door_toggled(button_pressed):
	panel_color.set_texture(door_on)
	emit_signal("is_door_closed")
	await get_tree().create_timer(0.1).timeout
	if $close_left_door.button_pressed == false:
		panel_color.set_texture(door_off)

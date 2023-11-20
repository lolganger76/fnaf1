extends Sprite2D






var is_mouse_paused = false
var block_input = 0
var is_escape_pressed = false
var time = 0
var buttonclicklength = 1
var is_it_over = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	
	var last_mouse = get_viewport().get_mouse_position()
	await get_tree().create_timer(0.06).timeout
	var mouse_location = get_viewport().get_mouse_position()
	block_input += delta
	self.position.x = int(round(self.position.x))
	var speed = Input.get_last_mouse_velocity()
	

	
	
	
	if block_input>=5:
		if Input.is_key_pressed(KEY_ESCAPE):
			is_escape_pressed = true
			time += delta
			if time>buttonclicklength:
				get_tree().quit()
		else:
			is_escape_pressed = false
			time = 0	
	if mouse_location.x > 570 && position.x > -186 && is_mouse_paused == false:
		position.x -= 2
	if mouse_location.x > 784 && position.x > -186 && is_mouse_paused == false:
		position.x -= 3
	if mouse_location.x > 1020 && position.x > -186 && is_mouse_paused == false:
		position.x -= 4
	if mouse_location.x < 570 && position.x < 172 && is_mouse_paused == false:
		position.x += 2
	if mouse_location.x < 344 && position.x < 172 && is_mouse_paused == false:
		position.x += 3	
	if mouse_location.x < 150 && position.x < 172 && is_mouse_paused == false:
		position.x += 4
	if mouse_location.x >= 500 && mouse_location.x <= 670:
		is_mouse_paused = true
	else:
		is_mouse_paused = false




func _on_timer_timeout():
	pass


func _on_fan_timer_timeout():
	pass


func _on_button_panel_left_is_door_closed(left_door_opened):
	pass






func _on_camera_animation_check():
	self.set_visible(false)


func _on_camera_animation_check_2():
	self.set_visible(true)

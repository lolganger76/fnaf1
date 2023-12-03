extends Sprite2D
signal right_light_on()
signal right_light_off()

var pressed = false


var randomnumber = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	self.set_visible(false) #makes light image invisible so you cant see the lights being on before clicking the lights first


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_right_light_timer_timeout(): #the logic behind the lights is that there is an image of the lights being on that it on top of the office sprite and all it does is just make visible when lights are on and invisible when lights are off and thats basically what this code does
	if AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.full > 0:
		emit_signal("right_light_on")
		var chosen_number = randomnumber.randf_range(0.03, 0.1)
		self.set_visible(false)
		$light_sound2.play()
		await get_tree().create_timer(chosen_number).timeout
		self.set_visible(true)
		$light_sound2.stop()
		$right_light_timer.wait_time = chosen_number
	if AllGlobalValues.is_right_light_on2 == false:
		emit_signal("right_light_off")
		self.set_visible(false)
		$light_sound2.stop()
	if AllGlobalValues.full == 0:
		self.set_visible(false)
		AllGlobalValues.is_right_light_on2 = false
		$light_sound2.stop()	



func _on_open_right_lights_toggled(button_pressed): #checks if other light is on and enables the other part of the script if the button is on
	pass





		

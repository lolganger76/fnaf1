extends Sprite2D

var pressed = false
var randomnumber = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	self.set_visible(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_light_timer_timeout():
	if pressed == true:
		var chosen_number = randomnumber.randf_range(0.03, 0.1)
		self.set_visible(false)
		$light_sound.play()
		await get_tree().create_timer(chosen_number).timeout
		self.set_visible(true)
		$light_sound.stop()
		$light_timer.wait_time = chosen_number
	if pressed == false:
		self.set_visible(false)
		$light_sound.stop()


func _on_open_left_lights_toggled(button_pressed):
		if AllGlobalValues.is_right_light_on == false:
			pressed = true
			if button_pressed == false || AllGlobalValues.is_right_light_on == true:
				pressed = false

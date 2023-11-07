extends Sprite2D


var randomnumber = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	self.set_visible(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_light_timer_timeout():
	var chosen_number = randomnumber.randf_range(0.1, 0.2)
	$light_timer.wait_time = chosen_number


func _on_open_left_lights_toggled(button_pressed):
		self.set_visible(true)
		$light_sound.play()
		await _on_light_timer_timeout()
		if button_pressed == false:
			self.set_visible(false)
			$light_sound.stop()

extends Button


# Called when the node enters the scene tree for the first time.
func _ready():
	self.set_visible(true)
	self.modulate = Color(1, 1, 1, 0)
	if AllGlobalValues.is_night_1_complete == false && AllGlobalValues.is_night_2_complete == false && AllGlobalValues.is_night_3_complete == false && AllGlobalValues.is_night_4_complete == false:
		$phone_call1.play()
	if AllGlobalValues.is_night_1_complete == true && AllGlobalValues.is_night_2_complete == false && AllGlobalValues.is_night_3_complete == false && AllGlobalValues.is_night_4_complete == false:
		$phone_call2.play()
	if AllGlobalValues.is_night_2_complete == true && AllGlobalValues.is_night_1_complete == true && AllGlobalValues.is_night_3_complete == false && AllGlobalValues.is_night_4_complete == false:
		$phone_call3.play()
	if AllGlobalValues.is_night_3_complete == true && AllGlobalValues.is_night_2_complete == true && AllGlobalValues.is_night_1_complete == true && AllGlobalValues.is_night_4_complete == false:
		$phone_call4.play()
	if AllGlobalValues.is_night_4_complete == true && AllGlobalValues.is_night_3_complete == true && AllGlobalValues.is_night_2_complete == true && AllGlobalValues.is_night_1_complete == true:
		$phone_call5.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if self.button_pressed == true && self.modulate == Color(1, 1, 1, 1):
		self.set_visible(false)
		$phone_call1.stop()
		$phone_call2.stop()
		$phone_call3.stop()
		$phone_call4.stop()
		$phone_call5.stop()
	if AllGlobalValues.is_night_1_complete == false:
		await get_tree().create_timer(25.9).timeout
		self.modulate = Color(1, 1, 1, 1)
		await get_tree().create_timer(10).timeout
		self.set_visible(false)
	if AllGlobalValues.is_night_1_complete == true:
		await get_tree().create_timer(25.9).timeout
		self.modulate = Color(1, 1, 1, 1)
		await get_tree().create_timer(10).timeout
		self.set_visible(false)
	if AllGlobalValues.is_night_2_complete == true:
		await get_tree().create_timer(25.9).timeout
		self.modulate = Color(1, 1, 1, 1)
		await get_tree().create_timer(10).timeout
		self.set_visible(false)
	if AllGlobalValues.is_night_3_complete == true:
		await get_tree().create_timer(25.9).timeout
		self.modulate = Color(1, 1, 1, 1)
		await get_tree().create_timer(10).timeout
		self.set_visible(false)
	if AllGlobalValues.is_night_4_complete == true:
		await get_tree().create_timer(4).timeout
		self.modulate = Color(1, 1, 1, 1)
		await get_tree().create_timer(8).timeout
		self.set_visible(false)	
		


func _on_control_2_death_static():
	self.set_visible(false)
	$phone_call1.stop()
	$phone_call2.stop()
	$phone_call3.stop()
	$phone_call4.stop()
	$phone_call5.stop()

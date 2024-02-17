extends Sprite2D
signal right_light_on()
signal right_light_off()
signal disablesa()



var check = false
var pressed = false

var chica = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/1-OFFICE_CHICA.png")
var default = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/RIGHT_LIGHT.png")

var randomnumber = RandomNumberGenerator.new()


# Called when the node enters the scene tree for the first time.
func _ready():
	self.set_visible(false) #makes light image invisible so you cant see the lights being on before clicking the lights first


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.chica_phase < 6:
		check = false


func _on_right_light_timer_timeout():
	if AllGlobalValues.is_right_light_on2 == true && AllGlobalValues.full > 0 && AllGlobalValues.chica_phase == 7 && check == false:
		check = true
		$jump_scare.play()
	if AllGlobalValues.chica_phase == 8:
		AllGlobalValues.is_right_door_on = false
		AllGlobalValues.is_right_light_on = false
		AllGlobalValues.is_right_light_on2 = false
		emit_signal("disablesa")
	if AllGlobalValues.chica_phase < 7:
		self.set_texture(default)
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





		


func _on_night_timer_in_office():
	self.set_texture(chica)

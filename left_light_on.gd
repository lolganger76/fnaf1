extends Sprite2D
signal left_light_on()
signal left_light_off()
signal ded()
signal close_cam()

var bonnie_here = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/1-OFFICE_BONNIE.png")
var bonnie_not_here = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/LEFT_LIGHT.png")

var first_time = false
var checky = false
var off = true
var youre_ded = false
var bonnie_position = RandomNumberGenerator.new()
var pressed = false
var randomnumber = RandomNumberGenerator.new()
var check = false

@onready var here = get_node(".")
# Called when the node enters the scene tree for the first time.
func _ready():
	self.set_visible(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.bonnie_phase <= 6 && AllGlobalValues.camera_off == true:
		first_time = true
	if AllGlobalValues.camera_off == false:
		first_time = false
	if AllGlobalValues.bonnie_phase == 7 && off == true && AllGlobalValues.camera_off == true && youre_ded == true && checky == false && off == true && first_time == false:
		checky = true
		print("hi")
		$bonnie_kill_counter.start()
	if AllGlobalValues.bonnie_phase == 7 && AllGlobalValues.camera_off == false && youre_ded == true:
		$bonnie_kill_counter.stop()
	if AllGlobalValues.bonnie_phase < 7:
		check = false
	if AllGlobalValues.is_left_door_on == false:
		off = true
	if AllGlobalValues.is_left_door_on == true:
		off = false


func _on_light_timer_timeout():
	if AllGlobalValues.bonnie_phase == 7 && off == true && AllGlobalValues.camera_off == true && youre_ded == false && first_time == false:
		youre_ded = true
	if youre_ded == true && AllGlobalValues.camera_off == false:
		emit_signal("ded")
	if AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.full > 0:
		emit_signal("left_light_on")
		var chosen_number = randomnumber.randf_range(0.03, 0.1)
		self.set_visible(false)
		$light_sound.play()
		await get_tree().create_timer(chosen_number).timeout
		self.set_visible(true)
		$light_sound.stop()
		$light_timer.wait_time = chosen_number
	if AllGlobalValues.full == 0:
		self.set_visible(false)
		AllGlobalValues.is_left_light_on2 = false	
		$light_sound.stop()
	if AllGlobalValues.is_left_light_on2 == false || AllGlobalValues.is_left_light_on == false:
		emit_signal("left_light_off")
		self.set_visible(false)
		$light_sound.stop()
	if AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.full > 0 && AllGlobalValues.bonnie_phase == 7 && check == false:
		check = true
		$jump_scare.play()
	if AllGlobalValues.bonnie_phase <= 6:
		here.set_texture(bonnie_not_here)
	if AllGlobalValues.is_left_light_on2 == true && AllGlobalValues.full > 0 && AllGlobalValues.bonnie_phase == 7:
		here.set_texture(bonnie_here)
		emit_signal("left_light_on")
		var chosen_number = randomnumber.randf_range(0.03, 0.1)
		self.set_visible(false)
		$light_sound.play()
		await get_tree().create_timer(chosen_number).timeout
		self.set_visible(true)
		$light_sound.stop()
		$light_timer.wait_time = chosen_number


func _on_open_left_lights_toggled(button_pressed):
		pass





func _on_bonnie_kill_counter_timeout():
	if first_time == false:
		emit_signal("close_cam")

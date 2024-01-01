extends Label


var movement_opp = RandomNumberGenerator.new()
signal night_over()
var amount = 1
var check = true

# Called when the node enters the scene tree for the first time.
func _ready():
	self.modulate = Color(1, 1, 1, 1)
	amount = 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.full == 0:
		self.modulate = Color(1, 1, 1, 0)
	if AllGlobalValues.night_timer == 1:
		self.text = "1AM"
	if AllGlobalValues.night_timer == 2:
		self.text = "2AM"
		if AllGlobalValues.bonnie_level != 20:
			AllGlobalValues.bonnie_level += 1
	if AllGlobalValues.night_timer == 3:
		self.text = "3AM"
		if AllGlobalValues.bonnie_level != 20:
			AllGlobalValues.bonnie_level += 1
		if AllGlobalValues.chica_level != 20:
			AllGlobalValues.chica_level += 1
		if AllGlobalValues.foxy_level != 20:
			AllGlobalValues.foxy_level += 1
	if AllGlobalValues.night_timer == 4:
		self.text = "4AM"
		if AllGlobalValues.bonnie_level != 20:
			AllGlobalValues.bonnie_level += 1
		if AllGlobalValues.chica_level != 20:
			AllGlobalValues.chica_level += 1
		if AllGlobalValues.foxy_level != 20:
			AllGlobalValues.foxy_level += 1
	if AllGlobalValues.night_timer == 5:
		self.text = "5AM"
	if AllGlobalValues.night_timer == 6:
		self.text = "6AM"
		emit_signal("night_over")
		AllGlobalValues.night_timer = 1
		get_tree().change_scene_to_file("res://6am_animation.tscn")


func _on_night_timeout():
	AllGlobalValues.night_timer += amount

func _on_control_time_over():
	$night.set_paused(true)


func _on_foxy_timeout():
	print("worked")
	var number = movement_opp.randi_range(0, 20)
	print(number)
	if AllGlobalValues.foxy_level >= number && check == true && AllGlobalValues.foxy_phase <= 3:
		print("moved")
		AllGlobalValues.foxy_phase += 1
	elif AllGlobalValues.foxy_level >= number && check == true && AllGlobalValues.foxy_phase == 3:
		return

func _on_camera_flip_prompt_triggered():
	check = false


func _on_camera_flip_prompt_triggered_2():
	check = true

extends Label


var night_save = "res://save_data/night.cfg"
var config = ConfigFile.new()
var load_response = config.load("res://save_data/night.cfg")
var check = false
var check1 = false
var check2 = false
var check3 = false
var check4 = false


# Called when the node enters the scene tree for the first time.
func _ready():
	self.modulate = Color(1, 1, 1, 1)
	load_game()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.full == 0:
		self.modulate = Color(1, 1, 1, 0)
	if AllGlobalValues.is_night_1_complete == false:
		self.text = "Night 1"
	if AllGlobalValues.is_night_1_complete == true:
		self.text = "Night 2"
	if AllGlobalValues.is_night_2_complete == true:
		self.text = "Night 3"
	if AllGlobalValues.is_night_3_complete == true:
		self.text = "Night 4"
	if AllGlobalValues.is_night_4_complete == true:
		self.text = "Night 5"
	if AllGlobalValues.is_game_complete == true:
		self.text = "Night 6"
	if AllGlobalValues.custom_night == true:
		self.text = "Night 7"

func _on_contu_timeout():
	pass


func _on_night_timer_night_over():
	if AllGlobalValues.is_night_1_complete == false && AllGlobalValues.is_game_complete == false && AllGlobalValues.is_night_2_complete == false && AllGlobalValues.is_night_3_complete == false && AllGlobalValues.is_night_4_complete == false && AllGlobalValues.custom_night == false:
		AllGlobalValues.is_night_1_complete = true
		save()
		return
	if AllGlobalValues.is_night_1_complete == true && AllGlobalValues.is_game_complete == false && AllGlobalValues.is_night_2_complete == false && AllGlobalValues.is_night_3_complete == false && AllGlobalValues.is_night_4_complete == false && AllGlobalValues.custom_night == false:
		AllGlobalValues.is_night_2_complete = true
		save()
		return
	if AllGlobalValues.is_night_2_complete == true && AllGlobalValues.is_game_complete == false && AllGlobalValues.is_night_1_complete == true && AllGlobalValues.is_night_3_complete == false && AllGlobalValues.is_night_4_complete == false && AllGlobalValues.custom_night == false:
		AllGlobalValues.is_night_3_complete = true	
		save()
		return
	if AllGlobalValues.is_night_3_complete == true && AllGlobalValues.is_night_2_complete == true && AllGlobalValues.is_game_complete == false && AllGlobalValues.is_night_1_complete == true && AllGlobalValues.is_night_4_complete == false && AllGlobalValues.custom_night == false:
		AllGlobalValues.is_night_4_complete = true
		save()
		return
	if AllGlobalValues.is_night_4_complete == true && AllGlobalValues.is_night_3_complete == true && AllGlobalValues.is_night_2_complete == true && AllGlobalValues.is_game_complete == false && AllGlobalValues.is_night_1_complete == true && AllGlobalValues.custom_night == false:
		AllGlobalValues.is_game_complete = true
		save()
		return
	if AllGlobalValues.is_game_complete == true && AllGlobalValues.is_night_4_complete == true && AllGlobalValues.is_night_3_complete == true && AllGlobalValues.is_night_2_complete == true && AllGlobalValues.is_night_1_complete == true && AllGlobalValues.custom_night == false:
		AllGlobalValues.custom_night = true
		save()
		return

func save():
	config.set_value("night_check", "one", AllGlobalValues.is_night_1_complete)
	config.set_value("night_check", "two", AllGlobalValues.is_night_2_complete)
	config.set_value("night_check", "three", AllGlobalValues.is_night_3_complete)
	config.set_value("night_check", "four", AllGlobalValues.is_night_4_complete)
	config.set_value("night_check", "five", AllGlobalValues.is_game_complete)
	config.set_value("night_check", "six", AllGlobalValues.custom_night)
	config.save(night_save)

func load_game():
		AllGlobalValues.is_night_1_complete  = config.get_value("night_check", "one", AllGlobalValues.is_night_1_complete)
		AllGlobalValues.is_night_2_complete  = config.get_value("night_check", "two", AllGlobalValues.is_night_2_complete)
		AllGlobalValues.is_night_3_complete  = config.get_value("night_check", "three", AllGlobalValues.is_night_3_complete)
		AllGlobalValues.is_night_4_complete  = config.get_value("night_check", "four", AllGlobalValues.is_night_4_complete)
		AllGlobalValues.is_game_complete  = config.get_value("night_check", "five", AllGlobalValues.is_game_complete)
		AllGlobalValues.custom_night  = config.get_value("night_check", "six", AllGlobalValues.custom_night)
	


func _on_control_2_death_static():
	self.set_visible(false)
	$contu.set_paused(true)

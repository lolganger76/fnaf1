extends Node2D

var night_save = "res://save_data/night.cfg"
var config = ConfigFile.new()
var load_response = config.load("res://save_data/night.cfg")

# Called when the node enters the scene tree for the first time.
func _ready():
	AllGlobalValues.is_night_1_complete  = config.get_value("night_check", "one", AllGlobalValues.is_night_1_complete)
	AllGlobalValues.is_night_2_complete  = config.get_value("night_check", "two", AllGlobalValues.is_night_2_complete)
	AllGlobalValues.is_night_3_complete  = config.get_value("night_check", "three", AllGlobalValues.is_night_3_complete)
	AllGlobalValues.is_night_4_complete  = config.get_value("night_check", "four", AllGlobalValues.is_night_4_complete)
	AllGlobalValues.is_game_complete  = config.get_value("night_check", "five", AllGlobalValues.is_game_complete)
	AllGlobalValues.custom_night  = config.get_value("night_check", "six", AllGlobalValues.custom_night)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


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


func _on_new_game_button_reset_game():
	AllGlobalValues.is_night_1_complete = false
	AllGlobalValues.is_night_2_complete = false
	AllGlobalValues.is_night_3_complete = false
	AllGlobalValues.is_night_4_complete = false
	AllGlobalValues.is_game_complete = false
	AllGlobalValues.custom_night = false
	save()
	load_game()

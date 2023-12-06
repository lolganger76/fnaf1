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

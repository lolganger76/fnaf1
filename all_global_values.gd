extends Node


var is_game_started = false
var is_night_1_complete = false
var is_night_2_complete = false
var is_night_3_complete = false
var is_night_4_complete = false
var is_game_complete = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	print(is_game_started)


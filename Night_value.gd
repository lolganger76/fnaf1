extends Label


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.is_night_1_complete == false:
		self.text = "1st Night"
	if AllGlobalValues.is_night_1_complete == true:
		self.text = "2nd Night"
	if AllGlobalValues.is_night_2_complete == true:
		self.text = "3rd Night"
	if AllGlobalValues.is_night_3_complete == true:
		self.text = "4th Night"
	if AllGlobalValues.is_night_4_complete == true:
		self.text = "5th Night"
	if AllGlobalValues.is_game_complete == true:
		self.text = "6th Night"
	if AllGlobalValues.custom_night == true:
		self.text = "7th Night"

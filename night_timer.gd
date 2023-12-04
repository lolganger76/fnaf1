extends Label

var amount = 1
var check = true

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.night_timer == 1:
		self.text = "1AM"
	if AllGlobalValues.night_timer == 2:
		self.text = "2AM"
	if AllGlobalValues.night_timer == 3:
		self.text = "3AM"
	if AllGlobalValues.night_timer == 4:
		self.text = "4AM"
	if AllGlobalValues.night_timer == 5:
		self.text = "5AM"
	if AllGlobalValues.night_timer == 6:
		self.text = "6AM"
		amount = 0


func _on_night_timeout():
	AllGlobalValues.night_timer += amount

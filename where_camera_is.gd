extends Label
signal cove()
signal west_hall()
signal reset_cam()
signal show_stage()
signal back_stage()
signal dining_area()
signal supply_closet()
signal w_hall()
signal restrooms()
signal kitchen()

# Called when the node enters the scene tree for the first time.
func _ready():
	self.text = "Show Stage"
	if self.text == "Show Stage":
		emit_signal("reset_cam")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if self.text == "Kitchen":
		emit_signal("kitchen")
	if self.text == "Restrooms":
		emit_signal("restrooms")
	if self.text == "W. Hall Corner":
		emit_signal("w_hall")
	if self.text == "Supply Closet":
		emit_signal("supply_closet")
	if self.text != "Dining Area":
		AllGlobalValues.west_hall = false
	if self.text == "Dining Area":
		AllGlobalValues.west_hall = true
		emit_signal("dining_area")
	if self.text == "Back Stage":
		emit_signal("back_stage")
	if self.text == "Show Stage":
		emit_signal("show_stage")
	if self.text == "Pirate Cove":
		emit_signal("cove")
	if self.text == "West Hall":
		emit_signal("west_hall")


func _on_cam_1a_hi():
	self.text = "Show Stage"


func _on_cam_1b_hi():
	self.text = "Dining Area"


func _on_cam_5_hi():
	self.text = "Back Stage"


func _on_cam_6_hi():
	self.text = "Kitchen"


func _on_cam_7_hi():
	self.text = "Restrooms"


func _on_cam_1c_hi():
	self.text = "Pirate Cove"


func _on_cam_3_hi():
	self.text = "Supply Closet"


func _on_cam_2a_hi():
	self.text = "West Hall"


func _on_cam_2b_hi():
	self.text = "W. Hall Corner"


func _on_cam_4b_hi():
	self.text = "E. Hall Corner"


func _on_cam_4a_hi():
	self.text = "East Hall"

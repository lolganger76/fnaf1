extends Label


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass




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

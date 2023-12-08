extends Label


# Called when the node enters the scene tree for the first time.
func _ready():
	self.modulate = Color(1, 1, 1, 0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_cam_6_hi():
	self.modulate = Color(1, 1, 1, 1)


func _on_cam_6_hello():
	self.modulate = Color(1, 1, 1, 0)

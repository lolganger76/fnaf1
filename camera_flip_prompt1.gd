extends Button
signal triggered2()


var check = true

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	AllGlobalValues.camera_off = false
	if self.is_hovered():
		AllGlobalValues.camera_off = true
		
		

extends Sprite2D

var check = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_flash_timeout():
	if AllGlobalValues.camera_off == true && check == false:
		self.set_visible(true)
		check = true
		return
	if AllGlobalValues.camera_off == true && check == true:
		self.set_visible(false)
		check = false
		return

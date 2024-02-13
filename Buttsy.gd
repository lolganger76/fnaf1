extends Button


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.chica_phase != 8:
		self.set_visible(false)
	if AllGlobalValues.chica_phase == 8:
		self.set_visible(true)
	if self.button_pressed:
		self.disabled = true
		$locked.play()
	if self.button_pressed == false:
		self.disabled = false

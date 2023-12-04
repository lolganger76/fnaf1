extends Button


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if self.button_pressed == true:
		$boop.play()
		await get_tree().create_timer(0.44).timeout	

extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready():
	self.modulate = Color(1, 1, 1, 0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_button_2_pressed():
	self.modulate = Color(1, 1, 1, 1)


func _on_black_screen_enable():
	self.modulate = Color(1, 1, 1, 0)

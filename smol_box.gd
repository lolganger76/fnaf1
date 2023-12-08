extends Sprite2D


var check = true

# Called when the node enters the scene tree for the first time.
func _ready():
	self.modulate = Color(1, 1, 1, 0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_timer_timeout():
	if check == true:
		self.modulate = Color(1, 1, 1, 1)
		check = false
		return
	if check == false:
		self.modulate = Color(1, 1, 1, 0)
		check = true
		return

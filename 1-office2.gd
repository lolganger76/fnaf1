extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready():
	self.enabled = false
	await get_tree().create_timer(7.7).timeout
	self.enabled = true
	self.make_current()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

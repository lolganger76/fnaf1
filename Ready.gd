extends Button


# Called when the node enters the scene tree for the first time.
func _ready():
	self.disabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_black_screen_enable():
	self.disabled = true


func _on_black_screen_disable():
	self.disabled = false

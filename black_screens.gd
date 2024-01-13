extends Sprite2D

signal disable()
signal enable()
var check = true


# Called when the node enters the scene tree for the first time.
func _ready():
	self.modulate = Color(1, 1, 1, 0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_key_pressed(KEY_ESCAPE) && check == true:
		check = false
		self.modulate = Color(1, 1, 1, 0)
		emit_signal("enable")


func _on_button_2_pressed():
	check = true
	self.modulate = Color(1, 1, 1, 1)
	emit_signal("disable")

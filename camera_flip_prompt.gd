extends Button
signal triggered()
signal triggered2()

var check = true
var check2 = true


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if self.is_hovered() && check == true && AllGlobalValues.camera_off == false:
		AllGlobalValues.is_right_light_on = false
		AllGlobalValues.is_right_light_on2 = false
		AllGlobalValues.is_left_light_on = false
		AllGlobalValues.is_left_light_on2 = false
		emit_signal("triggered")
		check = false
		await get_tree().create_timer(0.75).timeout
		check = true
	if self.is_hovered() && check == true && AllGlobalValues.camera_off == true:
		emit_signal("triggered2")
		check = false
		await get_tree().create_timer(0.75).timeout
		check = true



func _on_camera_animation_camera():
	self.disabled = true


func _on_camera_animation_camera_2():
	self.disabled = false

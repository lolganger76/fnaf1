extends Label


# Called when the node enters the scene tree for the first time.
func _ready():
	$Right_arrow.disabled = true
	$Right_arrow/left_arrow.disabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_right_arrow_pressed():
	if AllGlobalValues.freddy_level != 20:
		$blip_sound2.play()
		AllGlobalValues.freddy_level += 1
		self.text = str(AllGlobalValues.freddy_level)


func _on_left_arrow_pressed():
	if AllGlobalValues.freddy_level != 0:
		$blip_sound2.play()
		AllGlobalValues.freddy_level -= 1
		self.text = str(AllGlobalValues.freddy_level)


func _on_ready_pressed():
	$blip_sound2.play()
	get_tree().change_scene_to_file("res://office.tscn")


func _on_black_screen_enable():
	$Right_arrow.disabled = true
	$Right_arrow/left_arrow.disabled = true


func _on_black_screen_disable():
	$Right_arrow.disabled = false
	$Right_arrow/left_arrow.disabled = false

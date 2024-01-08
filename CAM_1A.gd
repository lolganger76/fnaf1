extends Button

signal hi()
var checky = true
var check = false
var colors = self.get_theme_stylebox("normal") 
var colors1 = self.get_theme_stylebox("hover")
var colors2 = self.get_theme_stylebox("disabled") 
var colors3 = self.get_theme_stylebox("pressed") 
var colors4 = self.get_theme_stylebox("focus") 
var off = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/CAM_BUTTONS/CAM_PRESSED1 (animation or stopped).png")
var on = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/6-CAMERAS/CAM_BUTTONS/CAM_PRESSED2 (switch animation sequence).png")

# Called when the node enters the scene tree for the first time.
func _ready():
	print("hi")
	if AllGlobalValues.reset_camera == true:
		emit_signal("hi")
		colors.texture = on
		colors1.texture = on
		colors2.texture = on
		colors3.texture = on
		colors4.texture = on
		AllGlobalValues.reset_camera = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	if self.button_pressed == true && check == false:
		emit_signal("hi")
		colors.texture = on
		colors1.texture = on
		colors2.texture = on
		colors3.texture = on
		colors4.texture = on
		check = true
	if self.button_pressed == false && check == true:
		check = false
		self.button_pressed = false



func _on_cam_1b_hi():
	if colors:
		colors.texture = off
		colors1.texture = off
		colors2.texture = off
		colors3.texture = off
		colors4.texture = off


func _on_cam_5_hi():
	if colors:
		colors.texture = off
		colors1.texture = off
		colors2.texture = off
		colors3.texture = off
		colors4.texture = off


func _on_cam_6_hi():
	if colors:
		colors.texture = off
		colors1.texture = off
		colors2.texture = off
		colors3.texture = off
		colors4.texture = off


func _on_cam_7_hi():
	if colors:
		colors.texture = off
		colors1.texture = off
		colors2.texture = off
		colors3.texture = off
		colors4.texture = off


func _on_cam_1c_hi():
	if colors:
		colors.texture = off
		colors1.texture = off
		colors2.texture = off
		colors3.texture = off
		colors4.texture = off


func _on_cam_3_hi():
	if colors:
		colors.texture = off
		colors1.texture = off
		colors2.texture = off
		colors3.texture = off
		colors4.texture = off


func _on_cam_2a_hi():
	if colors:
		colors.texture = off
		colors1.texture = off
		colors2.texture = off
		colors3.texture = off
		colors4.texture = off


func _on_cam_2b_hi():
	if colors:
		colors.texture = off
		colors1.texture = off
		colors2.texture = off
		colors3.texture = off
		colors4.texture = off


func _on_cam_4b_hi():
	if colors:
		colors.texture = off
		colors1.texture = off
		colors2.texture = off
		colors3.texture = off
		colors4.texture = off


func _on_cam_4a_hi():
	if colors:
		colors.texture = off
		colors1.texture = off
		colors2.texture = off
		colors3.texture = off
		colors4.texture = off


func _on_stage_reset():
	pass


func _on_where_camera_is_reset_cam():
	pass

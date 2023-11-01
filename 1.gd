extends Sprite2D

const buttonclicklength = 1
var timerstart = Time.get_ticks_msec()
var time = 0
var is_escape_pressed = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	

	
	
	if Input.is_key_pressed(KEY_ESCAPE):
		is_escape_pressed = true
		time += delta
		print(time)
		if time>buttonclicklength:
			get_tree().quit()
	else:
		is_escape_pressed = false
		time = 0	
		
		

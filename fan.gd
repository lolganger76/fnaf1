extends Sprite2D



var frame1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/FAN/1.png")
var frame2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/FAN/2.png")
var frame3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/FAN/3.png")

@onready var fan_animation = get_node(".")

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	fan_animation.set_texture(frame1)
	await get_tree().create_timer(0.1).timeout
	fan_animation.set_texture(frame2)
	await get_tree().create_timer(0.1).timeout
	fan_animation.set_texture(frame3)
	await get_tree().create_timer(0.1).timeout
	if AllGlobalValues.full == 0:
		self.set_visible(false)

extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready():
	self.set_visible(false)
	await get_tree().create_timer(2.7).timeout
	self.set_visible(true)
	await get_tree().create_timer(5).timeout
	self.set_visible(false)
	get_tree().change_scene_to_file("res://office.tscn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

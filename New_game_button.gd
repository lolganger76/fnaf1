extends Button


# Called when the node enters the scene tree for the first time.
func _ready():
	$lil_arrows.set_visible(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if self.is_hovered() == true:
		$lil_arrows.set_visible(true)
		$blip_sound.play()
	elif self.is_hovered() == false:
		$lil_arrows.set_visible(false)
		


extends Button


var check = false


# Called when the node enters the scene tree for the first time.
func _ready():
	$lil_arrows.set_visible(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	await get_tree().create_timer(5).timeout
	if self.is_hovered() == true && check == false:
		$lil_arrows.set_visible(true)
		$blip_sound.play()
		check = true
	elif self.is_hovered() == false:
		$lil_arrows.set_visible(false)
		check = false
		


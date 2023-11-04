extends Button

var check = false
var is_night_1_complete = false
var is_night_2_complete = false
var is_night_3_complete = false
var is_night_4_complete = false

# Called when the node enters the scene tree for the first time.
func _ready():
	$lil_arrows2.set_visible(false)
	$Night1.set_visible(false)
	$Night2.set_visible(false)
	$Night3.set_visible(false)
	$Night4.set_visible(false)
	$Night5.set_visible(false)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	await get_tree().create_timer(5).timeout
	if self.is_hovered() == true && check == false && is_night_1_complete == false:
		$lil_arrows2.set_visible(true)
		$blip_sound2.play()
		$Night1.set_visible(true)
		check = true
	elif self.is_hovered() == false:
		$lil_arrows2.set_visible(false)
		check = false
		$Night1.set_visible(false)

extends Button


var game_on = AllGlobalValues.is_game_started
var grab_values = AllGlobalValues.is_night_1_complete
var grab_values2 = AllGlobalValues.is_night_2_complete
var grab_values3 = AllGlobalValues.is_night_3_complete
var grab_values4 = AllGlobalValues.is_night_4_complete




var check = false
# Called when the node enters the scene tree for the first time.
func _ready():
	$lil_arrows2.set_visible(false)
	$Night1.set_visible(false)
	$Night2.set_visible(false)
	$Night3.set_visible(false)
	$Night4.set_visible(false)
	$Night5.set_visible(false)
	self.set_visible(false)

	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if game_on == false:
		await get_tree().create_timer(5).timeout
		self.set_visible(true)
		if self.is_hovered() == true && check == false && grab_values == false && game_on == false:
			$lil_arrows2.set_visible(true)
			$blip_sound2.play()
			$Night1.set_visible(true)
			check = true
		elif self.is_hovered() == true && check == false && grab_values == true && grab_values2 == false && game_on == false:
			$lil_arrows2.set_visible(true)
			$blip_sound2.play()
			$Night2.set_visible(true)
			check = true
		elif self.is_hovered() == true && check == false && grab_values == true && grab_values2 == true && grab_values3 == false && game_on == false:
			$lil_arrows2.set_visible(true)
			$blip_sound2.play()
			$Night3.set_visible(true)
			check = true
		elif self.is_hovered() == true && check == false && grab_values == true && grab_values2 == true && grab_values3 == true && grab_values4 == false && game_on == false:
			$lil_arrows2.set_visible(true)
			$blip_sound2.play()
			$Night4.set_visible(true)
			check = true
		elif self.is_hovered() == true && check == false && grab_values == true && grab_values2 == true && grab_values3 == true && grab_values4 == true && game_on == false:
			$lil_arrows2.set_visible(true)
			$blip_sound2.play()
			$Night5.set_visible(true)
			check = true
		elif self.is_hovered() == false && check == true && game_on == false:
			$lil_arrows2.set_visible(false)
			$Night1.set_visible(false)
			$Night2.set_visible(false)
			$Night3.set_visible(false)
			$Night4.set_visible(false)
			$Night5.set_visible(false)
			check = false

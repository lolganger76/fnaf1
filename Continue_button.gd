extends Button


var game_on = AllGlobalValues.is_game_started
var check2 = true



var check = false
# Called when the node enters the scene tree for the first time.
func _ready():
	$lil_arrows2.set_visible(false)
	$Night1.set_visible(false)
	self.set_visible(false)

	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if game_on == false:
		await get_tree().create_timer(5).timeout
		self.set_visible(true)
	if self.is_hovered() == true && check == false && AllGlobalValues.is_night_1_complete == false && game_on == false:
		$lil_arrows2.set_visible(true)
		$blip_sound2.play()
		$Night1.set_visible(true)
		$Night1.text = "Night 1"
		check = true
	if self.is_hovered() == true && check == false && AllGlobalValues.is_night_1_complete == true && AllGlobalValues.is_night_2_complete == false && game_on == false:
		$lil_arrows2.set_visible(true)
		$blip_sound2.play()
		$Night1.set_visible(true)
		$Night1.text = "Night 2"
		check = true
	if self.is_hovered() == true && check == false && AllGlobalValues.is_night_1_complete == true && AllGlobalValues.is_night_2_complete == true && AllGlobalValues.is_night_3_complete == false && game_on == false:
		$lil_arrows2.set_visible(true)
		$blip_sound2.play()
		$Night1.set_visible(true)
		$Night1.text = "Night 3"
		check = true
	if self.is_hovered() == true && check == false && AllGlobalValues.is_night_1_complete == true && AllGlobalValues.is_night_2_complete == true && AllGlobalValues.is_night_3_complete == true && AllGlobalValues.is_night_4_complete == false && game_on == false:
		$lil_arrows2.set_visible(true)
		$blip_sound2.play()
		$Night1.set_visible(true)
		$Night1.text = "Night 4"
		check = true
	if self.is_hovered() == true && check == false && AllGlobalValues.is_night_1_complete == true && AllGlobalValues.is_night_2_complete == true && AllGlobalValues.is_night_3_complete == true && AllGlobalValues.is_night_4_complete == true && game_on == false:
		$lil_arrows2.set_visible(true)
		$blip_sound2.play()
		$Night1.set_visible(true)
		$Night1.text = "Night 5"
		check = true
	if self.is_hovered() == false && check == true && game_on == false && check2 == true:
		$lil_arrows2.set_visible(false)
		$Night1.set_visible(false)
		check = false


func _on_black_screen_disable():
	check = true
	check2 = false


func _on_black_screen_enable():
	check = false
	check2 = true

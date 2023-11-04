extends Button


var game_on = AllGlobalValues.is_game_started
var grab_values = AllGlobalValues.is_night_1_complete
var grab_values2 = AllGlobalValues.is_night_2_complete
var grab_values3 = AllGlobalValues.is_night_3_complete
var grab_values4 = AllGlobalValues.is_night_4_complete

var check = false


# Called when the node enters the scene tree for the first time.
func _ready():
	$lil_arrows.set_visible(false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	await get_tree().create_timer(5).timeout
	if self.is_hovered() == true && check == false && game_on == false:
		$lil_arrows.set_visible(true)
		$blip_sound.play()
		check = true
	elif self.is_hovered() == false && game_on == false:
		$lil_arrows.set_visible(false)
		check = false
	if self.button_pressed == true:
		AllGlobalValues.is_game_started == true
		


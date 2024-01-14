extends Button

var game_on = AllGlobalValues.is_game_started
var check = false
var check2 = true
var check3 = false


# Called when the node enters the scene tree for the first time.
func _ready():
	check3 = false
	self.disabled = true
	if AllGlobalValues.is_game_complete == false:
		self.set_visible(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	await get_tree().create_timer(5).timeout
	check3 = true
	self.disabled = false
	self.set_visible(true)
	if self.is_hovered() == true && check == false && game_on == false && check3 == true:
		$"6th_night/lil_arrows".modulate = Color(1, 1, 1, 1)
		$"6th_night/blip_sound".play()
		check = true
	elif self.is_hovered() == false && check2 == true:
		$"6th_night/lil_arrows".modulate = Color(1, 1, 1, 0)
		check = false


func _on_black_screen_disable():
	check = true
	check2 = false


func _on_black_screen_enable():
	check = false
	check2 = true

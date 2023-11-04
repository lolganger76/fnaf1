extends Sprite2D


var game_on = AllGlobalValues.is_game_started


# Called when the node enters the scene tree for the first time.
func _ready():
	$block_input.set_visible(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_new_game_button_pressed():
	$block_input.set_visible(true)
	AllGlobalValues.is_game_started == true


func _on_continue_button_pressed():
	$block_input.set_visible(true)
	AllGlobalValues.is_game_started == true

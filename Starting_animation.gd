extends Sprite2D


var load_office = load("res://night112am.tscn")
var game_on = AllGlobalValues.is_game_started


# Called when the node enters the scene tree for the first time.
func _ready():
	$block_input.set_visible(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_new_game_button_pressed():
	await get_tree().create_timer(2).timeout
	$starting_cutscene_pt2.play("cutscene_fade")
	await get_tree().create_timer(8).timeout
	get_tree().change_scene_to_file("res://night112am.tscn")
	


func _on_continue_button_pressed():
	$block_input.set_visible(true)
	game_on = true


func _on_button_pressed():
	$block_input.set_visible(true)
	game_on = true

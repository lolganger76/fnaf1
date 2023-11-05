extends Sprite2D

var game_on = AllGlobalValues.is_game_started
# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.is_game_started == true:
		$second_timer.wait_time = 0.1
		$moving_bar.pause()
		


func _on_second_timer_timeout():
	if AllGlobalValues.is_game_started == false:	
		$moving_bar.play("bar_move")
		$second_timer.wait_time = 0.7
		await get_tree().create_timer(0.08).timeout
	elif AllGlobalValues.is_game_started == true:
		$second_timer.wait_time = 0.1
		
	

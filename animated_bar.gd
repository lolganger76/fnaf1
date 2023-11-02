extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_second_timer_timeout():
	$moving_bar.play("bar_move")
	$second_timer.wait_time = 0.7
	await get_tree().create_timer(0.08).timeout

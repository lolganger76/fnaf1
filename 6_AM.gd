extends Sprite2D

var check = false
var check1 = false
var check2 = false
var check3 = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if check3 == false:
		$SIX_AM.play()
		$AnimationPlayer.play("6_AM")
		check3 = true


func _on_timer_timeout():
	get_tree().change_scene_to_file("res://night112am.tscn")


func _on_timer_2_timeout():
	$YAYAYYAYYYYYYY.play()

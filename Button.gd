extends Button

var hello = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if $make_stuff_not_editable.button_pressed() == true:
		hello = true

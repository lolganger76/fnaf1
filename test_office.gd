extends Control

var scroll_speed = 100  # Adjust this value to control the scrolling speed
var texture_width = 1920  # Width of your panoramic texture

var sprite : Sprite2D  # Reference to the Sprite node

func _ready():
	sprite = $Sprite  # Assign the Sprite node using its path in the scene tree

func _process(delta):
	# Check if the sprite reference is valid
	if sprite != null:
		# Calculate the new offset based on the scroll speed and delta time
		var new_offset = sprite.rect_position.x + delta * scroll_speed
		
		# Wrap the texture around when it reaches the end
		new_offset = new_offset % texture_width
		
		# Update the texture offset to create the scrolling effect
		sprite.rect_position.x = new_offset
	else:
		print("Sprite node not found.")

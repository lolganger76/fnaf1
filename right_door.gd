extends Sprite2D
signal right_door_on()
signal right_door_off()

var check = false

var is_anim_done = true
var wait_time = 0.03 #this is just to prevent having to edit every single thing if the time was too low or too high
var door = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/STOPPED/104.png") #preloads textures
var door1 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/1.png")
var door2 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/2.png")
var door3 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/3.png")
var door4 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/4.png")
var door5 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/5.png")
var door6 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/6.png")
var door7 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/7.png")
var door8 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/8.png")
var door9 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/9.png")
var door10 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/10.png")
var door11 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/11.png")
var door12 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/12.png")
var door13 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/13.png")
var door14 = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/LEFT/14.png")


@onready var door_animation = get_node(".") #gets all textures preloaded



# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.full == 0 && door_animation.texture == door14:
		AllGlobalValues.is_right_door_on = false
		$door_sound2.play()
		door_animation.set_texture(door13)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door12)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door11)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door10)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door9)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door8)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door7)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door6)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door5)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door4)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door3)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door2)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door1)

func door_close(): #this is the door closing animation
	if AllGlobalValues.chica_phase != 8:
		AllGlobalValues.is_right_door_on = true
		emit_signal("right_door_on")
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door1)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door2)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door3)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door4)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door5)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door6)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door7)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door8)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door9)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door10)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door11)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door12)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door13)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door14)
		is_anim_done = false

func door_open(): #this is the door opening animation
	if AllGlobalValues.chica_phase != 8:
		emit_signal("right_door_off")
		door_animation.set_texture(door13)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door12)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door11)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door10)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door9)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door8)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door7)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door6)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door5)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door4)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door3)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door2)
		await get_tree().create_timer(wait_time).timeout
		door_animation.set_texture(door1)
		is_anim_done = true

func _on_close_right_door_toggled(button_pressed): #activates the animation when door button is pressed and forces you to wait until the animations are done before being able to click the door button again
	if AllGlobalValues.chica_phase != 8:
		if button_pressed == true && is_anim_done == true:
			check = false	
			$door_sound2.play()
			$button_panel_right/close_right_door.disabled = true
			door_close()
			await door_close()
			$button_panel_right/close_right_door.disabled = false
		if button_pressed == false && is_anim_done == false:
			check = true
			$door_sound2.play()
			$button_panel_right/close_right_door.disabled = true
			door_open()
			await door_open()
			$button_panel_right/close_right_door.disabled = false






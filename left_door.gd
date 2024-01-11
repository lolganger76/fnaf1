extends Sprite2D
signal left_door_on()
signal left_door_off()
signal locked()


var is_locked = false
var is_anim_done = true
var wait_time = 0.03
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


@onready var door_animation = get_node(".")



# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if AllGlobalValues.full == 0 && door_animation.texture == door14 && is_locked == false:
		$door_sound.play()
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

func door_close():
	if is_locked == false:
		AllGlobalValues.is_left_door_on = true
		emit_signal("left_door_on")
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

func door_open():
	if is_locked == false:
		AllGlobalValues.is_left_door_on = false
		emit_signal("left_door_off")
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





func _on_close_left_door_toggled(button_pressed):
	if button_pressed == true && is_anim_done == true && is_locked == false:	
		$door_sound.play()
		$button_panel_left/close_left_door.disabled = true
		door_close()
		await door_close()
		$button_panel_left/close_left_door.disabled = false
	if button_pressed == false && is_anim_done == false && is_locked == false:
		$door_sound.play()
		$button_panel_left/close_left_door.disabled = true
		door_open()
		await door_open()
		$button_panel_left/close_left_door.disabled = false
	if button_pressed == true && is_anim_done == true && AllGlobalValues.full == 0 && is_locked == false:
		$door_sound.play()
		$button_panel_left/close_left_door.disabled = true
		door_open()
		await door_open()
		$button_panel_left/close_left_door.disabled = false
	if is_locked == true:
		$locked.play()
		emit_signal("locked")
		


func _on_night_timer_lock_door():
	is_locked = true

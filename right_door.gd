extends Sprite2D

var is_anim_done = true
var wait_time = 0.03
var door = preload("res://textures/FNAF ASSETS REORGANIZED BY ENTEREST/3-THE_OFFICE/DOORS/STOPPED/104.png")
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
	self.flip_h = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func door_close():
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

func _on_close_right_door_toggled(button_pressed):
	if button_pressed == true && is_anim_done == true:	
		$door_sound2.play()
		$button_panel_right/close_right_door.disabled = true
		door_close()
		await door_close()
		$button_panel_right/close_right_door.disabled = false
	if button_pressed == false && is_anim_done == false:
		$door_sound2.play()
		$button_panel_right/close_right_door.disabled = true
		door_open()
		await door_open()
		$button_panel_right/close_right_door.disabled = false





func _on_open_right_lights_toggled(button_pressed):
	door_animation.set_texture(door)

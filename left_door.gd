extends Sprite2D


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
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_close_left_door_toggled(button_pressed):
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door1)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door2)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door3)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door4)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door5)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door6)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door7)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door8)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door9)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door10)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door11)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door12)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door13)
	await get_tree().create_timer(0.1).timeout
	door_animation.set_texture(door14)
	await get_tree().create_timer(0.1).timeout
	if button_pressed == false:
		door_animation.set_texture(door14)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door13)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door12)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door11)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door10)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door9)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door8)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door7)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door6)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door5)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door4)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door3)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door2)
		await get_tree().create_timer(0.1).timeout
		door_animation.set_texture(door1)
		await get_tree().create_timer(0.1).timeout

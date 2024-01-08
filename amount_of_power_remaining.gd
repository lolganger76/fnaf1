extends Label

var number = 5
var check4 = true
var percent = "%"
var three = RandomNumberGenerator.new()
var four = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	self.text = str(AllGlobalValues.full) + percent


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if 0 >= AllGlobalValues.full:
		self.set_visible(false)


func _on_power_timer_timeout():
	if AllGlobalValues.usage_amount == 1 && AllGlobalValues.full > 0:
		$power_timer.wait_time = 9.6
		AllGlobalValues.full -= 1
		self.text = str(AllGlobalValues.full) + percent
	if AllGlobalValues.usage_amount == 2 && AllGlobalValues.full > 0:
		$power_timer.wait_time = 4.8
		AllGlobalValues.full -= 1
		self.text = str(AllGlobalValues.full) + percent
	if AllGlobalValues.usage_amount == 3 && AllGlobalValues.full > 0:
		var three_bar = three.randi_range(2.9, 3.9)
		$power_timer.wait_time = three_bar
		AllGlobalValues.full -= 1
		self.text = str(AllGlobalValues.full) + percent
	if AllGlobalValues.usage_amount == 4 && AllGlobalValues.full > 0:
		var four_bar = four.randi_range(1.9, 2.9)
		$power_timer.wait_time = four_bar
		AllGlobalValues.full -= 1
		self.text = str(AllGlobalValues.full) + percent
	if AllGlobalValues.usage_amount == 5 && AllGlobalValues.full > 0:
		var four_bar = four.randi_range(1.5, 2)
		$power_timer.wait_time = four_bar
		AllGlobalValues.full -= 1
		self.text = str(AllGlobalValues.full) + percent


func _on_control_2_death_static():
	self.set_visible(false)
	$power_timer.set_paused(true)


func _on_control_2_lose_power():
	if check4 == true:
		AllGlobalValues.full -= 1
		check4 = false
		return
	if check4 == false:
		AllGlobalValues.full -= number
		number += 5
		self.text = str(AllGlobalValues.full) + percent

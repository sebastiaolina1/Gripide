extends Node2D
#wepon, level
var one = 21
var two = 11
var tree = 11
var four = 11
var cards = [11,21,31]
@export var sound_buy : AudioStreamPlayer2D
@onready var slots : Node2D= get_parent().get_node("slots")
func _process(delta):
	if one >10 and one <20:
		$"1/green".show()
		$"1/yellow".hide()
		$"1/red".hide()
	elif one >20 and one <30:
		$"1/green".hide()
		$"1/yellow".show()
		$"1/red".hide()
	elif one >30 and one <40:
		$"1/green".hide()
		$"1/yellow".hide()
		$"1/red".show()
	if one == 11:
		$"1/Pistol".show()
	else:
		$"1/Pistol".hide()
	if one == 21:
		$"1/Guns".show()
	else:
		$"1/Guns".hide()
	if one == 31:
		$"1/Bow".show()
	else:
		$"1/Bow".hide()
	
	
	
	if two == 11:
		$"2/Pistol".show()
	else:
		$"2/Pistol".hide()
	if two == 21:
		$"2/Guns".show()
	else:
		$"2/Guns".hide()
	if two == 31:
		$"2/Bow".show()
	else:
		$"2/Bow".hide()
	
	if tree == 11:
		$"3/Pistol".show()
	else:
		$"3/Pistol".hide()
	if tree == 21:
		$"3/Guns".show()
	else:
		$"3/Guns".hide()
	if tree == 31:
		$"3/Bow".show()
	else:
		$"3/Bow".hide()
	
	if four == 11:
		$"4/Pistol".show()
	else:
		$"4/Pistol".hide()
	if four == 21:
		$"4/Guns".show()
	else:
		$"4/Guns".hide()
	if four == 31:
		$"4/Bow".show()
	else:
		$"4/Bow".hide()

func _ready() -> void:
	one = cards.pick_random()
	two = cards.pick_random()
	tree = cards.pick_random()
	four = cards.pick_random()
func one_pressed():
	if one == 11:
		if Global.coin >= int(30*Global.inflação) && slots.lotado() == false:
			slots.add(11)
			Global.coin -= int(30*Global.inflação)
			sound_buy.play()
			one = cards.pick_random()
	if one == 21:
		if Global.coin >= int(45*Global.inflação) && slots.lotado() == false:
			slots.add(21)
			Global.coin -= int(45*Global.inflação)
			sound_buy.play()
			one = cards.pick_random()
	if one == 31:
		if Global.coin >= int(35*Global.inflação) && slots.lotado() == false:
			slots.add(31)
			Global.coin -= int(35*Global.inflação)
			sound_buy.play()
			one = cards.pick_random()

func two_pressed():
	print("macarena")
	if two == 11:
		if Global.coin >= int(30*Global.inflação) && slots.lotado() == false:
			slots.add(11)
			Global.coin -= int(30*Global.inflação)
			sound_buy.play()
			two = cards.pick_random()
	if two == 21:
		if Global.coin >= int(45*Global.inflação) && slots.lotado() == false:
			slots.add(21)
			Global.coin -= int(45*Global.inflação)
			sound_buy.play()
			two = cards.pick_random()
	if two == 31:
		if Global.coin >= int(35*Global.inflação) && slots.lotado() == false:
			slots.add(31)
			Global.coin -= int(35*Global.inflação)
			sound_buy.play()
			two = cards.pick_random()


func tree_pressed() -> void:
	if tree == 11:
		if Global.coin >= int(30*Global.inflação) && slots.lotado() == false:
			slots.add(11)
			Global.coin -= int(30*Global.inflação)
			sound_buy.play()
			tree = cards.pick_random()
	if tree == 21:
		if Global.coin >= int(45*Global.inflação) && slots.lotado() == false:
			slots.add(21)
			Global.coin -= int(45*Global.inflação)
			sound_buy.play()
			tree = cards.pick_random()
	if tree == 31:
		if Global.coin >= int(35*Global.inflação) && slots.lotado() == false:
			slots.add(31)
			Global.coin -= int(35*Global.inflação)
			sound_buy.play()
			tree = cards.pick_random()


func for_pressed() -> void:
	if four == 11:
		if Global.coin >= int(30*Global.inflação) && slots.lotado() == false:
			slots.add(11)
			Global.coin -= int(30*Global.inflação)
			sound_buy.play()
			four= cards.pick_random()
	if four == 21:
		if Global.coin >= int(45*Global.inflação) && slots.lotado() == false:
			slots.add(21)
			Global.coin -= int(45*Global.inflação)
			sound_buy.play()
			four = cards.pick_random()
	if four == 31:
		if Global.coin >= int(35*Global.inflação) && slots.lotado() == false:
			slots.add(31)
			Global.coin -= int(35*Global.inflação)
			sound_buy.play()
			four = cards.pick_random()

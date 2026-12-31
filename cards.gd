extends Node2D
#wepon, level
var one = 11
var two = 11
var tree = 11
var four = 11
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


func one_pressed():
	print("BOTAO CLICADO")

	if one == 11:
		if Global.coin >= 30 && slots.lotado() == false:
			slots.add(11)
			Global.coin -= 30
			sound_buy.play()
	if one == 21:
		if Global.coin >= 45 && slots.lotado() == false:
			slots.add(21)
			Global.coin -= 45
			sound_buy.play()

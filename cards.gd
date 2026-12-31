extends Node2D

var one = 11
var two = 11
var tree = 11
var four = 11
@export var sound_buy : AudioStreamPlayer2D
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


func one_pressed() -> void:
	if one == 11:
		if Global.coin >=30:
			print("macarena")
			Global.coin-=30
			sound_buy.play()

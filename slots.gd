extends Node2D
#slot, arma_index
@onready var wepon11 : Sprite2D = $"SLOT1/1"
@onready var wepon21 : Sprite2D = $"SLOT2/1"
@onready var wepon31 : Sprite2D = $"SLOT3/1"
@onready var wepon41 : Sprite2D = $"SLOT4/1"
@onready var wepon51 : Sprite2D = $"SLOT5/1"
@onready var wepon61 : Sprite2D = $"SLOT6/1"

@onready var wepon12 : Sprite2D = $"SLOT1/2"
@onready var wepon22 : Sprite2D = $"SLOT2/2"
@onready var wepon32 : Sprite2D = $"SLOT3/2"
@onready var wepon42 : Sprite2D = $"SLOT4/2"
@onready var wepon52 : Sprite2D = $"SLOT5/2"
@onready var wepon62 : Sprite2D = $"SLOT6/2"

@onready var wepon13 : Sprite2D = $"SLOT1/3"
@onready var wepon23 : Sprite2D = $"SLOT2/3"
@onready var wepon33 : Sprite2D = $"SLOT3/3"
@onready var wepon43 : Sprite2D = $"SLOT4/3"
@onready var wepon53 : Sprite2D = $"SLOT5/3"
@onready var wepon63 : Sprite2D = $"SLOT6/3"
func lotado():
	if Global.gun1>0 and Global.gun2>0 and Global.gun3>0 and Global.gun4>0 and Global.gun5>0 and Global.gun6>0:
		return true
	else:
		return false

func add(h):
	if h == 11:
		Global.air_damage+=3
		if Global.gun1 == 0:
			Global.gun1 = 11
		elif Global.gun2 == 0:
			Global.gun2 = 11
		elif Global.gun3 == 0:
			Global.gun3 = 11
		elif Global.gun4 == 0:
			Global.gun4 = 11
		elif Global.gun5 == 0:
			Global.gun5 = 11
		else:
			Global.gun6 = 11
	if h == 21:
		if Global.gun1 == 0:
			Global.gun1 = 21
		elif Global.gun2 == 0:
			Global.gun2 = 21
		elif Global.gun3 == 0:
			Global.gun3 = 21
		elif Global.gun4 == 0:
			Global.gun4 = 21
		elif Global.gun5 == 0:
			Global.gun5 = 21
		else:
			Global.gun6 = 21
	if h == 31:
		Global.air_damage+=5
		if Global.gun1 == 0:
			Global.gun1 = 31
		elif Global.gun2 == 0:
			Global.gun2 = 31
		elif Global.gun3 == 0:
			Global.gun3 = 31
		elif Global.gun4 == 0:
			Global.gun4 = 31
		elif Global.gun5 == 0:
			Global.gun5 = 31
		else:
			Global.gun6 = 21
func _process(_delta: float) -> void:
	if Global.gun1 == 11:
		wepon11.show()
	else:
		wepon11.hide()
	if Global.gun2 == 11:
		wepon21.show()
	else:
		wepon21.hide()
	if Global.gun3 == 11:
		wepon31.show()
	else:
		wepon31.hide()
	if Global.gun4 == 11:
		wepon41.show()
	else:
		wepon41.hide()
	if Global.gun5 == 11:
		wepon51.show()
	else:
		wepon51.hide()
	if Global.gun6 == 11:
		wepon61.show()
	else:
		wepon61.hide()
	
	
	if Global.gun1 == 21:
		wepon12.show()
	else:
		wepon12.hide()
	if Global.gun2 == 21:
		wepon22.show()
	else:
		wepon22.hide()
	if Global.gun3 == 21:
		wepon32.show()
	else:
		wepon32.hide()
	if Global.gun4 == 21:
		wepon42.show()
	else:
		wepon42.hide()
	if Global.gun5 == 21:
		wepon52.show()
	else:
		wepon52.hide()
	if Global.gun6 == 21:
		wepon62.show()
	else:
		wepon62.hide()
	
	
	
	if Global.gun1 == 31:
		wepon13.show()
	else:
		wepon13.hide()
	if Global.gun2 == 31:
		wepon23.show()
	else:
		wepon23.hide()
	if Global.gun3 == 31:
		wepon33.show()
	else:
		wepon33.hide()
	if Global.gun4 == 31:
		wepon43.show()
	else:
		wepon43.hide()
	if Global.gun5 == 31:
		wepon53.show()
	else:
		wepon53.hide()
	if Global.gun6 == 31:
		wepon63.show()
	else:
		wepon63.hide()
func sell(arg):
	if arg == 1:
		if Global.gun1 != 0:
			if Global.gun1==21:
				Global.coin+=45
			if Global.gun1==31:
				Global.coin+=35
			if Global.gun1==11:
				Global.coin+=20
			Global.gun1 = 0

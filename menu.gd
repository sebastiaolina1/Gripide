extends Node2D

@export var coins : Label
@export var spawn : Node2D
@onready var Player : CharacterBody2D = get_parent().get_node("GAME").get_node("Player")
# Called when the node enters the scene tree for the first time.

var time = 1 
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	coins.text = str(Global.coin)
func start():
	$cards._ready()
	spawn.on = false
	if time >1:
		Global.inflação*=1.1

func OUT() -> void:
	spawn.on = true
	time +=1
	Player.get_parent().show()
	hide()
	Player._ready()
	get_parent().get_node("GAME").process_mode = PROCESS_MODE_INHERIT
	process_mode = PROCESS_MODE_DISABLED

extends Node2D

@export var coins : Label
@onready var Player : CharacterBody2D = get_parent().get_node("GAME").get_node("Player")
# Called when the node enters the scene tree for the first time.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	coins.text = str(Global.coin)


func OUT() -> void:
	Player.get_parent().show()
	hide()
	Player._ready()
	get_parent().get_node("GAME").process_mode = PROCESS_MODE_INHERIT
	process_mode = PROCESS_MODE_DISABLED

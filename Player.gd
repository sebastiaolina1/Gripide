extends CharacterBody2D

var SPEED = 200.0
@export var tempo :Label
@export var wave : Label
@export var dinheiro : Label
@export var canvas : CanvasLayer
@export var sound_death = AudioStreamPlayer2D
var time = 0
var vida = 100
func dano(h):
	vida-= h
	print(vida)
func out():
	canvas.hide()
	for inimigo in get_tree().get_nodes_in_group("inimigos"):
			inimigo.queue_free()
	for coin in get_tree().get_nodes_in_group("coins"):
		coin.queue_free()
	vida = 100
	position = Vector2(600,300)
	get_parent().get_parent().get_node("MENU").show()
	get_parent().get_parent().get_node("MENU").start()
	get_parent().hide()
	get_parent().get_parent().get_node("MENU").process_mode = PROCESS_MODE_INHERIT
	get_parent().process_mode = PROCESS_MODE_DISABLED
func _ready():
	time = 0
	canvas.show()
	wave.text = str(int(wave.text)+1)
	Global.time *=1.1
	Global.rate *=0.6
	dinheiro.text = str(Global.coin)
func _physics_process(delta: float) -> void:
	if vida > Global.vida:
		vida = Global.vida
	SPEED = Global.speed
	if vida <=0:
		Global.coin = 0
		dinheiro.text = str(Global.coin)
		vida = 100
		time = 0
		wave.text = str(1)
		position = Vector2(600,300)
		for inimigo in get_tree().get_nodes_in_group("inimigos"):
			inimigo.queue_free()
		for coin in get_tree().get_nodes_in_group("coins"):
			coin.queue_free()
		Global.gun1 = 11
		Global.gun2 = 0
		Global.gun3 = 0
		Global.gun4 = 0
		Global.gun5 = 0
		Global.gun6 = 0
		Global.rate = 4
		Global.inflação = 1
	if Global.time-time <=0:
		out()
	time +=1*delta
	tempo.text = str(int((Global.time-time)))
	var directionx := Input.get_axis("ui_left", "ui_right")
	var directiony := Input.get_axis("ui_up", "ui_down")
	var direction = Vector2(directionx, directiony).normalized()
	if direction:
		velocity = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * delta)
		velocity.y = move_toward(velocity.y, 0, SPEED * delta)
	move_and_slide()
func coin(value):
	Global.coin +=value
	dinheiro.text = str(Global.coin)

extends CharacterBody2D

var SPEED = 200.0
@export var tempo :Label
@export var wave : Label
@export var dinheiro : Label
@export var canvas : CanvasLayer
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
	canvas.show()
	wave.text = str(int(wave.text)+1)
	Global.time *=1.5
	Global.rate *=0.70
	dinheiro.text = str(Global.coin)
func _physics_process(delta: float) -> void:
	if vida <=0:
		out()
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

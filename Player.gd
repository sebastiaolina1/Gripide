extends CharacterBody2D

var SPEED = 150.0
@export var tempo :Label
@export var wave : Label
var time = 0
var vida = 100
func dano(h):
	vida-= h
	print(vida)
func _ready():
	wave.text = str(int(wave.text)+1)
func _physics_process(delta: float) -> void:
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

extends CharacterBody2D

@export var drop : PackedScene
@export var perseguir = 300.0
@export var velocidade = 100.0

var vida = 25
var player
var direcao = Vector2.ZERO
var tempo = 0.0
func _ready():
	vida = Global.enemy_life
	player = get_tree().get_first_node_in_group("player")
func dano(h):
	vida -= h
	if vida <= 0:
		var x = randi_range(1,2)
		var dropado = drop.instantiate()
		get_tree().current_scene.add_child.call_deferred(dropado)
		dropado.global_position = global_position
		dropado.global_position.x += randi_range(-10,10)
		dropado.global_position.y += randi_range(-10,10)
		if x == 2:
			dropado = drop.instantiate()
			get_tree().current_scene.add_child.call_deferred(dropado)
			dropado.global_position = global_position
			dropado.global_position.x += randi_range(-10,10)
			dropado.global_position.y += randi_range(-10,10)
		$CollisionShape2D.set_deferred("disabled", true)
		get_tree().current_scene.get_node("GAME").get_node("hit").play()
		queue_free()

func _physics_process(delta):
	if player == null:
		return
	var distancia =global_position.distance_to(player.global_position)
	if distancia <=perseguir:
		direcao = global_position.direction_to(player.global_position)
	else:
		tempo -=delta
		if tempo <= 0:
			direcao = Vector2(randf_range(-1, 1),randf_range(-1, 1)).normalized()
			tempo = randf_range(1.0,3.0)
	velocity = direcao * velocidade
	move_and_slide()

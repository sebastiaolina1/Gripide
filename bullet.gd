extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(5.0).timeout
	queue_free()

var dano = 5
var atravessa = false
# Called every frame. 'delta' is the elapsed time since the previous frame.

@export var VELOCIDADE = 1000.0

func _physics_process(delta):
	position += transform.x * VELOCIDADE * delta


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("inimigos"):
		body.dano(dano)
		if not atravessa:
			queue_free()

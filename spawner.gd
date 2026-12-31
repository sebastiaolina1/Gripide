extends Node2D

@export var inimigo : PackedScene
var espera = 2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn()

func spawn():
	while true:
		var novo_inimigo = inimigo.instantiate()
		var x = randi_range(50,1100)
		var y = randi_range(50, 700)
		novo_inimigo.position = Vector2(x,y)
		get_parent().add_child(novo_inimigo)
		await get_tree().create_timer(espera).timeout
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

extends Node2D

@export var inimigo : PackedScene
var on = false
var spawning = false
func _ready() -> void:
	on = true
func spawn():
	spawning =true
	var player = get_tree().get_first_node_in_group("player")
	while on:
		var novo_inimigo = inimigo.instantiate()
		var x = randi_range(50, 1100)
		while abs(x-player.global_position.x) < 150:
			x = randi_range(50, 1100)
		var y  =randi_range(50,600)
		novo_inimigo.position= Vector2(x, y)
		get_parent().add_child.call_deferred(novo_inimigo)
		await get_tree().create_timer(Global.rate).timeout
	spawning = false
func _process(_delta: float):
	if on and not spawning:
		spawn()

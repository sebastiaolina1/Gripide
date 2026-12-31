extends Node2D

@export var inimigo : PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn()

func spawn():
	var player = get_tree().get_first_node_in_group("player")
	while true and process_mode == Node.PROCESS_MODE_INHERIT:
		var novo_inimigo = inimigo.instantiate()
		var x = randi_range(50,1100)
		while abs(x-player.global_position.x)<150:
			x = randi_range(50,1100)
		var y = randi_range(50, 700)
		novo_inimigo.position = Vector2(x,y)
		get_parent().add_child.call_deferred(novo_inimigo)
		await get_tree().create_timer(Global.rate).timeout
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

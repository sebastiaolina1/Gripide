extends Node2D

var max_dist = 500
var prox = null

func _process(_delta: float) -> void:
	var inimigos = get_tree().get_nodes_in_group("inimigos")
	prox = null 
	var menor_distancia = max_dist
	for inimigo in inimigos:
		var distancia = global_position.distance_to(inimigo.global_position)
		if distancia < menor_distancia:
			menor_distancia = distancia
			prox = inimigo
	if prox != null:
		look_at(prox.global_position)

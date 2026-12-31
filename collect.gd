extends Area2D

var valor = 1


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and not body.is_in_group("inimigos"):
		body.coin(valor)
		get_tree().current_scene.get_node("GAME").get_node("collect").play()
		get_parent().queue_free()

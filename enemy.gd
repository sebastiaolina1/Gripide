extends CharacterBody2D

var vida= 25
func dano(h):
	vida-=h
	if vida <0:
		queue_free()

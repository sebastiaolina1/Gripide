extends Node2D

@onready var custo : Label = $cust
@onready var namee : Label = $name
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	custo.text = str(int(45*Global.inflação))

extends Sprite2D

@export var bullet : PackedScene
@onready var spawn = $spawn
@export var sound_tiro : AudioStreamPlayer2D
var cooldawn = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
var can = true
func shoot():
	if can && Global.gun3 == 11:
		can = false
		var bala = null
		bala = bullet.instantiate()
		get_parent().get_parent().get_parent().get_parent().add_child(bala)
		bala.dano = 20+(Global.air_damage*2)
		bala.atravessa = false
		bala.scale*=0.75
		bala.global_position = spawn.global_position
		bala.global_rotation = spawn.global_rotation
		sound_tiro.play()
		await get_tree().create_timer(Global.cooldawn/cooldawn*0.5).timeout
		can = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Global.gun3 == 11:
		show()
	else:
		hide()
	shoot()
		

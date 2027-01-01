extends Sprite2D

@export var arrow : PackedScene
@onready var spawn = $spawn
@onready var sound_tiro : AudioStreamPlayer2D = $tiro
@onready var bow : Sprite2D = $bow
@onready var charged : Sprite2D = $charged
var cooldawn = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
var can = true
func shoot():
	if can && Global.gun4 == 31:
		can = false
		var flecha = null
		charged.show()
		bow.hide()
		await get_tree().create_timer(Global.cooldawn/cooldawn*0.5).timeout
		charged.hide()
		
		flecha = arrow.instantiate()
		get_parent().get_parent().get_parent().get_parent().add_child(flecha)
		flecha.dano = 20+(Global.air_damage*2.5)
		flecha.show()
		flecha.atravessa = false
		flecha.scale*=0.75
		flecha.global_position = spawn.global_position
		flecha.global_rotation = spawn.global_rotation
		sound_tiro.play()
		bow.show()
		await get_tree().create_timer(Global.cooldawn/cooldawn*0.5).timeout
		can = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Global.gun4 == 31:
		show()
	else:
		hide()
	shoot()
		

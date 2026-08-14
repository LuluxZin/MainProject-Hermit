extends Marker2D

@onready var bullet = preload("res://scenes/player/bullet.tscn")

@onready var aiming = $"../StateMachine/Aiming"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	aiming.shoot.connect(shoot)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func shoot():
	print("received")
	var inst_bullet = bullet.instantiate()
	inst_bullet.global_position = global_position
	inst_bullet.direction = global_position.direction_to(get_global_mouse_position())
	
	get_tree().current_scene.add_child(inst_bullet) 
	

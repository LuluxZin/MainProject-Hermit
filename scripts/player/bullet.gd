extends Area2D

var direction: Vector2
var speed = 1000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rotation = direction.angle()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position +=  direction * speed * delta 
	

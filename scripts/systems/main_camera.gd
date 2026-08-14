extends Camera2D

@export var target: Node2D


# Called when the node enters the scene tree for the first time.

func _process(delta: float) -> void:
	if target:
		global_position = target.global_position.round()

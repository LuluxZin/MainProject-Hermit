extends CharacterBody2D

var movement_type: String = "disabled"

var speed: int = 300
	
func get_input():
	if movement_type == "disabled":
		velocity = Vector2.ZERO
		return
		
	var input_direction = Input.get_vector("left","right", "up", "down") 
	velocity = input_direction * speed

	
func _physics_process(delta: float) -> void:
	print(movement_type)
	get_input()
	move_and_slide()

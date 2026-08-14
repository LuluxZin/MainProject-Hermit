extends State

@export var idle_state: State
@export var aiming_state: State

func enter_state() -> void:
	owner.movement_type = "moving"
	
	
func exit_state() -> void:
	owner.movement_type = "disabled"
func update(_delta: float) -> void:
	if Input.get_vector("left", "right", "up", "down") == Vector2.ZERO:
		switch_state.emit(idle_state)
	if Input.is_action_just_pressed("aim"):
		switch_state.emit(aiming_state)
		
	

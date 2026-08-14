extends State

@export var idle_state: State

signal shoot

func enter_state() -> void:
	owner.movement_type = "disabled"

func update(_delta: float) -> void:
	if Input.is_action_just_released("aim"):
		switch_state.emit(idle_state)
	if Input.is_action_just_pressed("m1"):
		print("emit")
		shoot.emit()

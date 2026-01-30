class_name Player extends CharacterBody2D

@onready var input_component: InputComponent = $InputComponent
@onready var movement_compoenent: MovementCompoenent = $MovementCompoenent


const SPEED = 300.0



func _physics_process(delta: float) -> void:
	# Read input component
	input_component._process(delta)
	
	# Read movement Component
	movement_compoenent.direction = input_component.move_dir
	movement_compoenent._physics_process(delta)

	

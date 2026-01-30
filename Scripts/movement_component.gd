class_name MovementCompoenent extends Node

@export var body: CharacterBody2D
@export var sprite: Node2D
@export var speed := 200

var direction: Vector2 = Vector2.ZERO


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	#if no body do notjomg
	if body == null:
		return
		
	#flipping of sprite
	if body.get_global_mouse_position().x < body.global_position.x :
		sprite.flip_h = false
	elif body.get_global_mouse_position().x > body.global_position.x :
		sprite.flip_h = true
		
	
 	
		
	#Movement
	body.velocity.x = direction.x * speed
	body.velocity.y = direction.y * speed
	
	body.move_and_slide()
	

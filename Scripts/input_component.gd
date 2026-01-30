class_name InputComponent extends Node

var move_dir: Vector2 = Vector2.ZERO



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	move_dir = Input.get_vector("move_left","move_right","move_up","move_down")
 

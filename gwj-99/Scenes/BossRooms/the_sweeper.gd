extends Node3D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.z -= 0.1


func _on_area_3d_body_entered(body: Node3D) -> void:
	print("hit something!!!")
	if !body.is_in_group("Player"):
		print("killing something!!")
		body.queue_free()

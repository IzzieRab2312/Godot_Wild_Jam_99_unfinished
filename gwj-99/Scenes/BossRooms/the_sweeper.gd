extends Node3D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.z -= 0.1


func _on_area_3d_body_entered(body: Node3D) -> void:
	if !body.is_in_group("Player"):
		if body.is_in_group("Enemy"):
			body.take_damage(10000000)
		else:
			body.queue_free()

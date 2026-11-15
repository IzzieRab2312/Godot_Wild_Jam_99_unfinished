extends Area3D


func _process(delta: float) -> void:
	global_position.z -= 0.1


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemy"):
		body.take_damage(10.0)
	

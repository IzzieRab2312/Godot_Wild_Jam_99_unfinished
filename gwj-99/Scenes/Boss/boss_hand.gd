extends Area3D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.y -=0.1

func _on_body_entered(body: Node3D) -> void:
	if body.has_method("damage"):
		body.damage(10)

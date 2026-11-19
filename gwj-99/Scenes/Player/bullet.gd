extends Area3D

@onready var mesh_instance_3d: MeshInstance3D = $MeshInstance3D
@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D
@onready var gpu_particles_3d: GPUParticles3D = $GPUParticles3D

var direction: Vector3
var speed = 20.0
var damage = 20
var shooter : Node3D

func _process(delta: float) -> void:
	if !direction: return
	global_position += direction * speed * delta

func _on_body_entered(body: Node3D) -> void:
	if shooter!=null:
		if shooter.is_in_group("Enemy"):
			if body.has_method("damage"):
				body.damage(damage)
		elif shooter.is_in_group("Player"):
			if body.has_method("take_damage"):
				body.take_damage(damage)
	mesh_instance_3d.visible = false
	collision_shape_3d.disabled = true
	gpu_particles_3d.emitting = true


func _on_gpu_particles_3d_finished() -> void:
	queue_free()

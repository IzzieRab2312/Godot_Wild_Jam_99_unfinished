extends Node3D


@export var enemies: Array[PackedScene]
@export var player: CharacterBody3D
@export var enemies_parent: Node3D
@export var enemies_spawn_points: Array[Node3D]

func _ready() -> void:
	SignalHub.enemies_spawn_points.connect(get_new_spawn_points)

func get_new_spawn_points(new_spawn_points: Array) -> void:
	enemies_spawn_points.clear()
	enemies_spawn_points = new_spawn_points
	spawn_wave(4)

func spawn_wave(enemies_to_spawn: int) -> void:
	if enemies_spawn_points.size() != 0:
		for i in enemies_to_spawn:
			var n_enemy = enemies.get(randi_range(0, enemies.size() - 1)).instantiate()
			enemies_parent.add_child(n_enemy)
			n_enemy.global_position = enemies_spawn_points.get(randi_range(0, enemies_spawn_points.size() - 1)).global_position
			n_enemy.player = player

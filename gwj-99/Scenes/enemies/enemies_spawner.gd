extends Node3D


@export var enemies: Array[PackedScene]
@export var bosses: Array[PackedScene]
@export var player: CharacterBody3D
@export var enemies_parent: Node3D
@export var enemies_spawn_points: Array[Node3D]

var is_spawning_in_boss_room: bool

func _ready() -> void:
	SignalHub.enemies_spawn_points.connect(get_new_spawn_points)

func get_new_spawn_points(new_spawn_points: Array, is_boss_room) -> void:
	enemies_spawn_points.clear()
	enemies_spawn_points = new_spawn_points
	is_spawning_in_boss_room = is_boss_room
	spawn_wave(4)

func spawn_wave(enemies_to_spawn: int) -> void:
	if enemies_spawn_points.size() != 0:
		if is_spawning_in_boss_room:
				var n_boss = bosses.get(randi_range(0, bosses.size() - 1)).instantiate()
				enemies_parent.add_child(n_boss)
				n_boss.global_position = enemies_spawn_points.get(randi_range(0, enemies_spawn_points.size() - 1)).global_position
				n_boss.player = player
		else:
			for i in enemies_to_spawn:
				var random_range = randi_range(0, enemies_spawn_points.size() - 1)
				var n_enemy = enemies.get(randi_range(0, enemies.size() - 1)).instantiate()
				enemies_parent.add_child(n_enemy)
				n_enemy.global_position = enemies_spawn_points.get(random_range).global_position
				n_enemy.player = player
				enemies_spawn_points.remove_at(random_range)
				await get_tree().create_timer(0.1).timeout
				n_enemy.velocity = Vector3(0, 0, 0)

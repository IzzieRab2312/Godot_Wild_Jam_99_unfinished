extends Node3D


@export var enemies: Array[PackedScene]
@export var bosses: Array[PackedScene]
@export var player: CharacterBody3D
@export var enemies_parent: Node3D

var spawn_points: Array
var is_spawning_in_boss_room: bool
var enemies_alive: int


func _ready() -> void:
	SignalHub.enemies_spawn_points.connect(get_new_spawn_points)
	SignalHub.enemy_died.connect(on_enemy_died)
	SignalHub.check_enemies_alive.connect(check_enemies_alive)
	await get_tree().create_timer(0.1).timeout

func on_enemy_died() -> void:
	enemies_alive -= 1
	if enemies_alive <= 0:
		spawn_wave(randi_range(3, 9), spawn_points)

func check_enemies_alive() -> void:
	if enemies_alive <= 0:
		spawn_wave(randi_range(3, 9), spawn_points)

func get_new_spawn_points(new_spawn_points: Array, is_boss_room) -> void:
	spawn_points.clear()
	spawn_points = new_spawn_points
	is_spawning_in_boss_room = is_boss_room

func spawn_wave(enemies_to_spawn: int, enemies_Array: Array) -> void:
	print(spawn_points.size(), " ", spawn_points.size())
	enemies_Array = spawn_points.duplicate()
	if is_spawning_in_boss_room:
		if !enemies_Array.is_empty():
			var n_boss = bosses.get(randi_range(0, bosses.size() - 1)).instantiate()
			enemies_parent.add_child(n_boss)
			n_boss.global_position = enemies_Array.get(randi_range(0, enemies_Array.size() - 1)).global_position
			n_boss.player = player
			spawn_points.clear()
	else:
		enemies_alive = enemies_to_spawn
		for i in enemies_to_spawn:
			print(spawn_points.size())
			spawn_points.shuffle()
			var n_enemy = enemies.get(randi_range(0, enemies.size() - 1)).instantiate()
			enemies_parent.add_child(n_enemy)
			n_enemy.global_position = enemies_Array.get(0).global_position
			enemies_Array.remove_at(0)
			n_enemy.player = player

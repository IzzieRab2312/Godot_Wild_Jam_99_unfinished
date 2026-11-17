extends Node


signal make_room
signal destroy_current_rooms_floor(int)
signal enemies_spawn_points(Array, bool)
<<<<<<< HEAD
signal enemy_died
signal Boss_takes_damage(new_health: int)
signal boss_fight_started(boss_name: String, boss_max_health: int)
signal boss_defeate

func emit_boss_defeated() -> void:
	boss_defeate.emit()

func emit_boss_fight_started(boss_name: String, Boss_max_health: int) -> void:
	boss_fight_started.emit(boss_name, Boss_max_health)

func emit_boss_takes_damage(new_damage: int) -> void:
	Boss_takes_damage.emit(new_damage)

func emit_enemy_died() -> void:
	enemy_died.emit()
=======
signal game_over
signal restart
>>>>>>> GameOver

func emits_enemies_spawn_points(Spawm_points: Array, is_boss_room: bool) -> void:
	enemies_spawn_points.emit(Spawm_points, is_boss_room)
signal player(CharacterBody3D)

func emit_DCRF(floor_to_be_Destryed: int) -> void:
	destroy_current_rooms_floor.emit(floor_to_be_Destryed)

func emit_make_room() -> void:
	make_room.emit()

func emit_player(player_node : CharacterBody3D):
	player.emit(player_node)
<<<<<<< HEAD
=======
	print("Emit player signal hub thing")

func emit_game_over():
	game_over.emit()
>>>>>>> GameOver

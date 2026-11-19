extends Node


signal make_room
signal destroy_current_rooms_floor(int)
signal enemies_spawn_points(Array, bool)
signal enemy_died
signal Boss_takes_damage(new_health: int)
signal boss_fight_started(boss_name: String, boss_max_health: int)
signal boss_defeate
signal game_over
signal shop_buy_button_pressed(String, int)
signal player_change_health(int)
signal player_change_DMG(int)
signal change_player_health(int)
signal check_enemies_alive
signal check_timer
signal stop_player_turning(bool)

func emit_stop_player_turning(turning: bool) -> void:
	stop_player_turning.emit(turning)

func emit_check_timer() -> void:
	check_timer.emit()

func emit_check_enemies_alive() -> void:
	check_enemies_alive.emit()

func emit_change_player_health(value: int) -> void:
	change_player_health.emit(value)

func emit_player_change_DMG(new_multiplier: int) -> void:
	player_change_DMG.emit(new_multiplier)

func emit_player_change_health(value: int) -> void:
	player_change_health.emit(value)

func emit_shop_buy_button_pressed(effecting: int, value: int) -> void:
	shop_buy_button_pressed.emit(effecting, value)

func emit_boss_defeated() -> void:
	boss_defeate.emit()

func emit_boss_fight_started(boss_name: String, Boss_max_health: int) -> void:
	boss_fight_started.emit(boss_name, Boss_max_health)

func emit_boss_takes_damage(new_damage: int) -> void:
	Boss_takes_damage.emit(new_damage)

func emit_enemy_died() -> void:
	enemy_died.emit()

func emits_enemies_spawn_points(Spawm_points: Array, is_boss_room: bool) -> void:
	enemies_spawn_points.emit(Spawm_points, is_boss_room)
signal player(CharacterBody3D)

func emit_DCRF(floor_to_be_Destryed: int) -> void:
	destroy_current_rooms_floor.emit(floor_to_be_Destryed)

func emit_make_room() -> void:
	make_room.emit()

func emit_player(player_node : CharacterBody3D):
	player.emit(player_node)

func emit_game_over():
	game_over.emit()

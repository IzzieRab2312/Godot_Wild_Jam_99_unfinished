extends Node


signal make_room
signal destroy_current_rooms_floor(int)
signal enemies_spawn_points(Array, bool)

func emits_enemies_spawn_points(Spawm_points: Array, is_boss_room: bool) -> void:
	enemies_spawn_points.emit(Spawm_points, is_boss_room)

func emit_DCRF(floor_to_be_Destryed: int) -> void:
	destroy_current_rooms_floor.emit(floor_to_be_Destryed)

func emit_make_room() -> void:
	make_room.emit()

extends Node


signal make_room
signal destroy_current_rooms_floor(int)
signal enemies_spawn_points(Array)

func emits_enemies_spawn_points(Spawm_points: Array) -> void:
	enemies_spawn_points.emit(Spawm_points)

func emit_DCRF(floor_to_be_Destryed: int) -> void:
	destroy_current_rooms_floor.emit(floor_to_be_Destryed)

func emit_make_room() -> void:
	make_room.emit()

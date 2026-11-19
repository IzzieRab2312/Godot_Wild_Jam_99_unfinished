extends Node3D

@onready var navigation_region_3d: NavigationRegion3D = $NavigationRegion3D
@onready var random_room_maker: Node3D = $RandomRoomMaker
@onready var timer: Timer = $Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(0.15).timeout
	navigation_region_3d.bake_navigation_mesh()
	SignalHub.destroy_current_rooms_floor.connect(_on_room_destroy)
	timer.start(randf_range(30, 45))
	SignalHub.boss_fight_started.connect(on_boss_fight_started)
	SignalHub.check_timer.connect(check_timer)

func check_timer() -> void:
	if timer.is_stopped():
		timer.start(randf_range(30, 45))

func on_boss_fight_started(something, somethingelse) -> void:
	timer.stop()

func _on_room_destroy(room_destroyed):
	await get_tree().create_timer(0.19).timeout
	navigation_region_3d.bake_navigation_mesh()
	print("baked mesh!!")


func _on_timer_timeout() -> void:
	SignalHub.emit_DCRF(GlobalVars.current_room)
	timer.start(randf_range(30, 45))

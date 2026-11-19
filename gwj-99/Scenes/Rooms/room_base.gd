extends Node3D

@onready var r_floor: MeshInstance3D = $StaticBody3D/Floor
@onready var floor_collision: CollisionShape3D = $StaticBody3D/FloorCollision

@export var boss_to_spawn: PackedScene
@export var spawn_points: Array[Node3D]
@export var is_boss_room: bool
@export var the_sweeper: PackedScene

var has_made_room: bool = false
var room_number: int
var kill_floor: bool
var the_sweeper_spawn_point: Marker3D

func _ready() -> void:
	SignalHub.destroy_current_rooms_floor.connect(Check_room_number)
	if is_boss_room:
		the_sweeper_spawn_point = $TheSweeperSpawnPoint
		r_floor = $NavigationRegion3D/StaticBody3D/Floor
		floor_collision = $NavigationRegion3D/StaticBody3D/FloorCollision

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player") and !has_made_room:
		SignalHub.emit_make_room()
		has_made_room = true
		SignalHub.emits_enemies_spawn_points(spawn_points, is_boss_room)
		if !is_boss_room:
			SignalHub.emit_check_enemies_alive()
			SignalHub.emit_check_timer()
		if is_boss_room:
			var n_sweeper = the_sweeper.instantiate()
			add_child(n_sweeper)
			n_sweeper.global_position = the_sweeper_spawn_point.global_position

func _process(delta: float) -> void:
	if r_floor:
		if kill_floor:
			r_floor.transparency += 0.1
		if r_floor.transparency >= 1:
			if floor_collision:
				floor_collision.queue_free()
				r_floor.queue_free()
				kill_floor = false
				GlobalVars.current_room += 1


func Check_room_number(room_to_be_Destroyed__number: int) -> void:
	if room_number == room_to_be_Destroyed__number:
		destroy_floor()

func destroy_floor() -> void:
	kill_floor = true
	

extends Node3D

@onready var r_floor: MeshInstance3D = $StaticBody3D/Floor
@onready var floor_collision: CollisionShape3D = $StaticBody3D/FloorCollision
@onready var boss_spawn_point: Marker3D = $BossSpawnPoint

@export var boss_to_spawn: PackedScene
@export var spawn_points: Array[Node3D]

var has_made_room: bool = false
var room_number: int
var kill_floor: bool

func _ready() -> void:
	SignalHub.destroy_current_rooms_floor.connect(Check_room_number)


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player") and !has_made_room:
		SignalHub.emit_make_room()
		SignalHub.emits_enemies_spawn_points(spawn_points)
		has_made_room = true

func _process(delta: float) -> void:
	if kill_floor:
		r_floor.transparency += 0.1
	if r_floor.transparency >= 1:
		if floor_collision:
			floor_collision.queue_free()
			GlobalVars.current_room += 1


func Check_room_number(room_to_be_Destroyed__number: int) -> void:
	if room_number == room_to_be_Destroyed__number:
		destroy_floor()

func destroy_floor() -> void:
	kill_floor = true
	

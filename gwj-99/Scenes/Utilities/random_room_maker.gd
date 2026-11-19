extends Node3D

@export var furnature: Array[PackedScene]
@export var boss_rooms: Array[PackedScene]
@export var room_types: Array[PackedScene]
@export var Rooms_Node: Node3D
@export var room_spawn_distance = 15
@export var number_of_items_to_spawn: int = 5
@export var shop: PackedScene

var spawn_shop_room: bool = false
var start_enemy_spawning: bool = false
var items: Array[Node3D]
var current_room: float = 0

func spawn_room() -> void:
	var spawn_shop_math = (current_room + 1) / 5
	if  spawn_shop_math == 1 or spawn_shop_math == 2 or spawn_shop_math == 3 or spawn_shop_math == 4:
		boss_rooms.shuffle()
		var next_room = boss_rooms.get(randi_range(0, boss_rooms.size() - 1)).instantiate()
		Rooms_Node.add_child(next_room)
		next_room.global_position.y = -room_spawn_distance * current_room
		next_room.room_number = current_room + 1
		spawn_shop_room = true
	elif spawn_shop_room:
		var next_room = shop.instantiate()
		Rooms_Node.add_child(next_room)
		next_room.global_position.y = -room_spawn_distance * current_room
		next_room.room_number = current_room + 1
		spawn_shop_room = false
	else:
		room_types.shuffle()
		var next_room = room_types.get(randi_range(0, room_types.size() - 1)).instantiate()
		Rooms_Node.add_child(next_room)
		next_room.global_position.y = -room_spawn_distance * current_room
		next_room.room_number = current_room + 1
		for i in number_of_items_to_spawn:
			make_item(next_room, current_room)
	current_room += 1

func make_item(next_room, current_floor) -> void:
	furnature.shuffle()
	var n_item = furnature.get(randi_range(0, furnature.size() -1)).instantiate()
	next_room.add_child(n_item)
	n_item.global_position.z = randf_range(-11.0, 11.0)
	n_item.global_position.x = randf_range(-11.0, 11.0)
	n_item.global_rotation.y = randf_range(0.0, 180.0)
	n_item.global_position.y = -room_spawn_distance * current_floor
	n_item.room_number = current_floor + 1
	items.append(n_item)
	await get_tree().create_timer(0.05).timeout
	if n_item:
		if n_item.Colliding_bodies.size() >= 1:
			n_item.queue_free()
			make_item(next_room, current_floor)

func _ready() -> void:
	spawn_room()
	SignalHub.make_room.connect(spawn_room)

extends Node3D

@onready var area_shape = $OtherItemsDetectionArea
@onready var static_body_3d: StaticBody3D = $StaticBody3D

@export var item_to_replace_me: PackedScene

var Colliding_bodies: Array[Area3D]
var room_number: int

func _on_other_items_detection_area_area_entered(area: Area3D) -> void:
	Colliding_bodies.append(area)

func _ready() -> void:
	SignalHub.destroy_current_rooms_floor.connect(turn_into_physics)

func turn_into_physics(room_destryed_number: int) -> void:
	if room_destryed_number == room_number:
		static_body_3d.queue_free()
		var n_item = item_to_replace_me.instantiate()
		get_parent().get_parent().get_parent().get_parent().add_child(n_item)
		n_item.global_position = global_position
		n_item.global_rotation = global_rotation
		queue_free()

extends Node3D

@onready var area_shape = $OtherItemsDetectionArea

var Colliding_bodies: Array[Area3D]

func _on_other_items_detection_area_area_entered(area: Area3D) -> void:
	Colliding_bodies.append(area)

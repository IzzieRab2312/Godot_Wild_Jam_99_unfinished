extends Node3D

@onready var area_shape = $OtherItemsDetectionArea

func _ready() -> void:
	area_shape.has_overlapping_areas

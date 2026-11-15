extends Node3D

@onready var navigation_region_3d: NavigationRegion3D = $NavigationRegion3D
@onready var random_room_maker: Node3D = $RandomRoomMaker


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(0.8).timeout
	navigation_region_3d.bake_navigation_mesh(true)
	SignalHub.destroy_current_rooms_floor.connect(_on_room_destroy)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_room_destroy(room_destroyed):
	print("Before await")
	await get_tree().create_timer(1.0).timeout
	navigation_region_3d.bake_navigation_mesh(true)
	print("On room destroy main")

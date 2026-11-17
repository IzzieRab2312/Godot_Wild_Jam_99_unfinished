extends Node3D

@onready var navigation_region_3d: NavigationRegion3D = $NavigationRegion3D
@onready var random_room_maker: Node3D = $RandomRoomMaker
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(0.01).timeout
	navigation_region_3d.bake_navigation_mesh()
	SignalHub.destroy_current_rooms_floor.connect(_on_room_destroy)
<<<<<<< HEAD
	timer.start(randf_range(30, 60))
=======

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
>>>>>>> GameOver

func _on_room_destroy(room_destroyed):
	await get_tree().create_timer(0.19).timeout
	navigation_region_3d.bake_navigation_mesh()
	print("baked mesh!!")


func _on_timer_timeout() -> void:
	SignalHub.emit_DCRF(GlobalVars.current_room)
	timer.start(randf_range(30, 60))

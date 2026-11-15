extends Node3D

@onready var navigation_region_3d: NavigationRegion3D = $NavigationRegion3D
@onready var random_room_maker: Node3D = $RandomRoomMaker
@onready var game_over_screen: ColorRect = %GameOverScreen

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(0.8).timeout
	navigation_region_3d.bake_navigation_mesh(true)
	SignalHub.destroy_current_rooms_floor.connect(_on_room_destroy)
	SignalHub.game_over.connect(_on_game_over)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_room_destroy(room_destroyed):
	print("Before await")
	await get_tree().create_timer(1.0).timeout
	navigation_region_3d.bake_navigation_mesh(true)
	print("On room destroy main")

func _on_game_over():
	game_over_screen.show()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true

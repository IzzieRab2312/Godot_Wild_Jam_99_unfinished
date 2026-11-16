extends Node3D

@onready var navigation_region_3d: NavigationRegion3D = $NavigationRegion3D
@onready var random_room_maker: Node3D = $RandomRoomMaker
@onready var game_over_screen: ColorRect = %GameOverScreen
@onready var restart_button = $PlayerUI/GameOverScreen/PanelContainer/MarginContainer/VBoxContainer/Restart
@onready var quit_button = $PlayerUI/GameOverScreen/PanelContainer/MarginContainer/VBoxContainer/Quit

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_over_screen.process_mode = Node.PROCESS_MODE_ALWAYS
	await get_tree().create_timer(0.8).timeout
	navigation_region_3d.bake_navigation_mesh(true)
	SignalHub.destroy_current_rooms_floor.connect(_on_room_destroy)
	SignalHub.game_over.connect(_on_game_over)
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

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

func _on_restart_pressed():
	GlobalVars.current_room = 0
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_quit_pressed():
	get_tree().quit()

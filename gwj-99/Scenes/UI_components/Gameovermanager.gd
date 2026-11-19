extends Node3D

@onready var game_over_screen: ColorRect = $"../CanvasLayer/GameOverScreen"
@onready var stats_label: Label = $"../CanvasLayer/GameOverScreen/PanelContainer/MarginContainer/VBoxContainer/StatsLabel"
@onready var restart_button: Button = $"../CanvasLayer/GameOverScreen/PanelContainer/MarginContainer/VBoxContainer/RestartButton"
@onready var main_menu_button: Button = $"../CanvasLayer/GameOverScreen/PanelContainer/MarginContainer/VBoxContainer/MainMenuButton"
@onready var quit_button: Button = $"../CanvasLayer/GameOverScreen/PanelContainer/MarginContainer/VBoxContainer/QuitButton"


func _ready() -> void:
	game_over_screen.process_mode = Node.PROCESS_MODE_ALWAYS
	SignalHub.game_over.connect(_on_game_over)
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	main_menu_button.pressed.connect(_on_mainmenu_pressed)

func _on_game_over():
	stats_label.text = "You lasted until room %d" % GlobalVars.current_room
	game_over_screen.show()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true

func _on_restart_pressed():
	GlobalVars.current_room = 1
	GlobalVars.scraps = 0
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_quit_pressed():
	get_tree().quit()

func _on_mainmenu_pressed():
	GlobalVars.current_room = 1
	GlobalVars.scraps = 0
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/mainmenu/main_menu.tscn")

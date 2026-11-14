extends Control

@export var main_scene: PackedScene

@onready var main_buttons: Control = $MainButtons
@onready var controls: Control = $Controls
@onready var options: Panel = $Options
@onready var music_slider: HSlider = $Options/MusicSlider

func _ready() -> void:
	main_buttons.show()
	options.hide()
	controls.hide()

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_packed(main_scene)


func _on_controls_button_pressed() -> void:
	main_buttons.hide()
	controls.show()


func _on_settings_button_pressed() -> void:
	main_buttons.hide()
	options.show()


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_conrtrols_back_button_pressed() -> void:
	main_buttons.show()
	controls.hide()


func _on_settings_back_pressed() -> void:
	options.hide()
	main_buttons.show()

const DEFAULT_BUS_LAYOUT = preload("uid://ivynmkoiy7qv")

func _on_music_slider_value_changed(value: float) -> void:
	var db = db_to_linear(value)
	AudioServer.set_bus_volume_db(2, db)
	print(AudioServer.get_bus_volume_db(2))


func _on_sound_slider_value_changed(value: float) -> void:
	var db = db_to_linear(value)
	AudioServer.set_bus_volume_db(1, db)
	print(AudioServer.get_bus_volume_db(1))


func _on_master_slider_value_changed(value: float) -> void:
	var db = db_to_linear(value)
	AudioServer.set_bus_volume_db(0, db)
	print(AudioServer.get_bus_volume_db(0))

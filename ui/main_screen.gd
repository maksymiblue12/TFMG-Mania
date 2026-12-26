extends Control

@onready var continue_button=$Control/CenterContainer/VBoxContainer/Button
@onready var new_game_button=$Control/CenterContainer/VBoxContainer/Button2
@onready var settings_button=$Control/CenterContainer/VBoxContainer/Button3
@onready var quit_button=$Control/CenterContainer/VBoxContainer/Button4

func _ready() -> void:
	if (!GameState.has_save()):
		continue_button.disabled=true

func _on_continue_pressed() -> void:
	GameState.load_save()

func _on_new_game_pressed() -> void:
	GameState.load_new_game()

func _on_settings_pressed() -> void:
	GameState.open_settings(self.on_open_settings,self.on_close_settings)

func on_open_settings():
	get_tree().paused=true
	$Control.visible=false

func on_close_settings():
	get_tree().paused=false
	$Control.visible=true

func _on_quit_pressed() -> void:
	get_tree().quit()

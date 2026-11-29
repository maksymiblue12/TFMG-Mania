class_name TilePickerTabContainer
extends Control

var screens
var current_screen:int=0

func _ready() -> void:
	screens=get_children().slice(1)

func update_screens():
	for i in range(len(screens)):
		var s=screens[i]
		s.visible=i==current_screen

func _on_button_left_pressed() -> void:
	current_screen-=1
	if (current_screen<0):
		current_screen=len(screens)-1
	update_screens()

func _on_button_right_pressed() -> void:
	current_screen+=1
	current_screen%=len(screens)
	update_screens()

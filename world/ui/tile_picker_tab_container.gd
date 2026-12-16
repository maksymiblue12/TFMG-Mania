class_name TilePickerTabContainer
extends MarginContainer

const OPTION=preload("res://world/ui/tile_picker_option.tscn")

var screens:Array=[]
var current_screen:int=0

var domain=&"Main"

func _ready() -> void:
	load_screens()
	update_screens()

func load_screen(data):
	var main=ScrollContainer.new()
	main.name=data["name"]
	add_child(main)
	screens.append(main)
	var v_container=VBoxContainer.new()
	v_container.size_flags_horizontal=v_container.size_flags_horizontal|SizeFlags.SIZE_EXPAND_FILL
	v_container.size_flags_vertical=v_container.size_flags_vertical|SizeFlags.SIZE_EXPAND_FILL
	main.add_child(v_container)
	for i in data["tiles"]:
		var t=GameState.tile_states.get_tile(i)
		var c:TilePickerOption=OPTION.instantiate()
		c.texture=t["tile_picker_image"]
		c.tile=i
		c.cost=t["cost"]
		c.function_to_call_name=t["extra"].get("tile_picker",{}).get("function","")
		v_container.add_child(c)
		c.sprite.flip_h=t["extra"].get("tile_picker",{}).get("flip_h",false)

func load_screens():
	for i in GameState.tile_states.get_domain(domain):
		load_screen(i)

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

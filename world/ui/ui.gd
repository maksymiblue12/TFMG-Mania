class_name UI
extends CanvasLayer

@onready var anim_player:AnimationPlayer=$MarginContainer/HBoxContainer/AnimationPlayer
@onready var tile_preview:TilePreview=$MarginContainer/VBoxContainer/HBoxContainer/TilePreview
@onready var money_label:Label=$MarginContainer/TopBar/Label

var tile_picker_open:bool=false

var current_screen:Control

func _ready() -> void:
	GameState.ui=self
	GameState.money_changed.connect(self.on_money_changed)

func on_money_changed(new_value:int):
	money_label.text=str(new_value)+"$"

func toggle_tile_picker_screen(open:bool,check:bool=false):
	if (open):
		if (check and tile_picker_open): return
		anim_player.play("tile_picker_open")
	else:
		if (check and !tile_picker_open): return
		anim_player.play("tile_picker_close")

func show_screen(screen:Control):
	GameState.showing_screen=true
	$MarginContainer.add_child(screen)
	current_screen=screen

func hide_screen():
	current_screen.queue_free()
	GameState.showing_screen=false

func on_tile_picker_opened():
	tile_picker_open=true

func on_tile_picker_closed():
	tile_picker_open=false

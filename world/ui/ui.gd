class_name UI
extends CanvasLayer

@onready var tile_picker_anim:AnimationPlayer=$MarginContainer/HBoxContainer/AnimationPlayer
@onready var tile_preview:TilePreview=$MarginContainer/VBoxContainer/HBoxContainer/TilePreview
@onready var money_label:Label=$MarginContainer/TopBar/Label
@onready var power_label:Label=$MarginContainer/TopBar/Label2
@onready var transition_anim:AnimationPlayer=$Transition/AnimationPlayer
@onready var change_grid_button:Button=$MarginContainer/VBoxContainer2/BottomBar/Button
@onready var placement_info_label:Label=$MarginContainer/VBoxContainer2/Label
@onready var tile_picker_container:TilePickerContainer=$MarginContainer/HBoxContainer/Panel/MarginContainer

var tile_picker_open:bool=false

var current_screen:Control
var transition_callback:Callable
var animation_running:bool=false

func _ready() -> void:
	GameState.ui=self
	GameState.money_changed.connect(self.on_money_changed)
	GameState.power_manager.power_changed.connect(self.on_power_changed)
	GameState.sync_ui()

func on_money_changed(new_value:int):
	money_label.text=str(new_value)+"$"

func on_power_changed(new_power:float,new_stored_power:float):
	power_label.text=str(new_power)+"|"+str(snappedf(new_stored_power,0.1))

func toggle_tile_picker_screen(open:bool,check:bool=false):
	if (open):
		if (check and tile_picker_open): return
		tile_picker_anim.play("tile_picker_open")
	else:
		if (check and !tile_picker_open): return
		tile_picker_anim.play("tile_picker_close")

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

func set_tile_picker_domain(domain:StringName):
	tile_picker_container.set_active_container(domain)

func start_transition(_callback:Callable):
	transition_callback=_callback
	transition_anim.play("transition_start")
	animation_running=true

func middle_transition():
	transition_callback.call()
	await get_tree().create_timer(0.5).timeout
	transition_anim.play("transition_end")

func end_transition():
	animation_running=false

func _change_grid() -> void:
	start_transition(GameState.world.change_grid)

func set_change_grid_button_text(text:String):
	change_grid_button.text=text

func set_placement_info(text:String):
	placement_info_label.text=text

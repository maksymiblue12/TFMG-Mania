extends Node

#region Variables

const SETTINGS=preload("res://ui/settings/settings.tscn")

var in_world:bool=false

# signals
signal rotated_tile_to_place
signal money_changed(new_value:int)
signal reload_preview_signal(force:bool)

# systems
var belt_manager:BeltManager
var world:World
var ui:UI
var power_manager:PowerManager=PowerManager.new()
var recipe_manager:RecipeManager=RecipeManager.new()
var tile_states:TileStateManager=TileStateManager.new()
var easter_eggs:EasterEggs=EasterEggs.new()

# world data
var tile:StringName
var tile_to_place:Building
var tool:GameConstants.TOOL_TYPE

# ui data
var showing_screen:bool=false
var money:int=0

#endregion

#region Signal
func reload_preview(force:bool=false):
	reload_preview_signal.emit(force)

func sync_ui():
	update_money(0)
	power_manager.sync_power()
#endregion

#region Money
func update_money(amount:int):
	money+=amount
	money_changed.emit(money)

func can_afford_tile():
	return true
	#return money>=tile_states.get_tile(tile).cost
#endregion

#region Tile
func get_placable_tile():
	return tile_to_place.get_copy()

func set_placable_tile(_tile:StringName):
	reload_preview(true)
	tile_to_place=tile_states.get_tile(_tile).scene.instantiate()
	tile_to_place.on_set_current_tile()
	tile=_tile
#endregion

#region Tool
func set_tool(tool_type:GameConstants.TOOL_TYPE):
	ui.toggle_tile_picker_screen(tool_type==GameConstants.TOOL_TYPE.place,true)
	if (tool_type!=tool): ui.set_placement_info("")
	tool=tool_type
#endregion

#region SaveManagement
func has_save():
	return false

func load_save():
	return false

func load_new_game():
	get_tree().change_scene_to_packed(preload("res://world/world.tscn"))
#endregion

#region Settings
func open_settings(on_open:Callable,on_close:Callable):
	var s:Control=SETTINGS.instantiate()
	s.load_data(on_close)
	get_tree().root.get_children()[0].add_child(s)
	on_open.call()
	return s
#endregion

#region Lifecycle
func init_state() -> void:
	set_placable_tile(&"belt")
	set_tool(GameConstants.TOOL_TYPE.place)

func _input(event: InputEvent) -> void:
	if (!in_world): return
	if (showing_screen): return
	if (event.is_action_pressed("rotate_building")):
		tile_to_place.rotate_tile()
		rotated_tile_to_place.emit()
		reload_preview()
	easter_eggs._input(event)
	tile_to_place.preview_input(event)

func _process(delta: float) -> void:
	if (!in_world): return
	power_manager._process(delta)
#endregion

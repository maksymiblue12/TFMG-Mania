class_name Square
extends Node2D

#region Variables
signal mouse_enter(enter:bool,interact:bool)

@onready var panel:Panel=$Panel

var grid:Grid
var x_index:int
var y_index:int
var grid_id:int

var stylebox:StyleBoxFlat
var has_mouse:bool=false

var has_tile:bool=false
var tile:Building
#endregion

#region Helpers
func get_neighbours():
	return [
		grid.get_square_or_null(grid_id,x_index-1,y_index),
		grid.get_square_or_null(grid_id,x_index,y_index-1),
		grid.get_square_or_null(grid_id,x_index+1,y_index),
		grid.get_square_or_null(grid_id,x_index,y_index+1),
	]

func get_direction_neighbours():
	return {
		GameConstants.DIRECTION.LEFT:grid.get_square_or_null(grid_id,x_index-1,y_index),
		GameConstants.DIRECTION.UP:grid.get_square_or_null(grid_id,x_index,y_index-1),
		GameConstants.DIRECTION.RIGHT:grid.get_square_or_null(grid_id,x_index+1,y_index),
		GameConstants.DIRECTION.DOWN:grid.get_square_or_null(grid_id,x_index,y_index+1),
	}

func get_square_relative(offset:Vector2):
	return grid.get_square_or_null(grid_id,x_index+offset.x,y_index+offset.y)
#endregion

#region TileManagement
func set_tile(_tile:Node2D,reparent_instead:bool=false):
	stop_highlight()
	has_tile=true
	tile=_tile
	tile.z_index=1
	tile.square=self
	if (reparent_instead):
		tile.reparent(self)
	else:
		add_child(tile)

func on_tile_removed():
	has_tile=false
#endregion

#region Highlighting
func set_image(texture:Texture2D,offset:Vector2,texture_rotation:GameConstants.DIRECTION,flipped_h:bool=false):
	$Sprite2D.texture=texture
	$Sprite2D.position=offset
	$Sprite2D.rotation_degrees=GameConstants.DIRECTION_TO_ROTATION[texture_rotation]
	$Sprite2D.flip_h=flipped_h

func reload_preview(force:bool):
	if (force):
		stop_highlight(false)
	if (!has_mouse or has_tile):
		return
	if (!GameState.get_placable_tile().can_place_at(self)):
		stop_highlight(false)
		return
	highlight(false)

func highlight(interaction:bool):
	if (interaction):
		modulate=Color(1.0, 0.8, 0.8, 1.0)
	else:
		GameState.tile_to_place.set_highlight_square(self)

func stop_highlight(from_tile:bool=true):
	modulate=Color(1,1,1)
	if (from_tile):
		GameState.tile_to_place.stop_preview()
	else:
		set_image(null,Vector2.ZERO,GameConstants.DIRECTION.UP)
	stylebox.bg_color=Color(0.0, 0.0, 0.0, 0.0)
#endregion

#region MouseDetection
func _on_mouse_entered() -> void:
	if (has_mouse): return
	has_mouse=true
	if (GameState.tool==GameConstants.TOOL_TYPE.interact or GameState.tool==GameConstants.TOOL_TYPE.destroy):
		if (has_tile):
			mouse_enter.emit(true,true)
			highlight(true)
	else:
		if (!GameState.get_placable_tile().can_place_at(self) or has_tile): return
		mouse_enter.emit(true,false)
		highlight(false)

func _on_mouse_exited() -> void:
	if (!has_mouse): return
	has_mouse=false
	mouse_enter.emit(false,false)
	stop_highlight(false)

func on_mouse_click():
	if (!has_mouse or GameState.ui.animation_running or !grid.visible): return
	if (!has_tile and GameState.tool==GameConstants.TOOL_TYPE.place and GameState.can_afford_tile()):
		var t=GameState.get_placable_tile()
		if (!t.can_place_at(self)): return
		set_tile(t)
	elif (has_tile and GameState.tool==GameConstants.TOOL_TYPE.interact):
		tile.on_interact()
	elif (has_tile and GameState.tool==GameConstants.TOOL_TYPE.destroy):
		tile.destroy()
#endregion

#region Lifecycle
func create(_grid,x,y,_grid_id):
	panel.size=GameConstants.SQUARE_SIZE
	grid=_grid
	x_index=x
	y_index=y
	grid_id=_grid_id
	var s=(panel.get_theme_stylebox("panel") as StyleBoxFlat).duplicate()
	s.border_width_left=(4.0 if x_index==0 else 2.0)/60.0*GameConstants.SQUARE_SIZE.x
	s.border_width_right=(4.0 if x_index==grid.grids[grid_id]["size"].x-1 else 2.0)/60.0*GameConstants.SQUARE_SIZE.x
	s.border_width_top=(4.0 if y_index==0 else 2.0)/60.0*GameConstants.SQUARE_SIZE.x
	s.border_width_bottom=(4.0 if y_index==grid.grids[grid_id]["size"].y-1 else 2.0)/60.0*GameConstants.SQUARE_SIZE.x
	panel.add_theme_stylebox_override("panel",s)
	stylebox=s

	GameState.reload_preview_signal.connect(self.reload_preview)

func _unhandled_input(event: InputEvent) -> void:
	if (event.is_action_pressed("mouse_left")):
		on_mouse_click()
#endregion

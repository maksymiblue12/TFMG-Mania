class_name CoalGenerator
extends BaseMultiTileBuilding

@onready var production_timer:Timer=$Timer

var producing:bool=false

#region Static
static func get_scene():
	return preload("res://tiles/generators/coal_generator/coal_generator.tscn")

static func get_tile_picker_image():
	return preload("res://assets/textures/buildings/frog.png")
#endregion

#region Helpers
func get_direction():
	return GameConstants.NEXT_DIRECTION[dir]
#endregion

#region PowerProduction
func try_start_production():
	if (producing): return
	special_tile_lookup["input"].pop_accepted_item()
	start_production()

func start_production():
	producing=true
	GameState.power_manager.start_production(self,5,self.pause_production)
	production_timer.start(10)

func pause_production(stop:bool):
	production_timer.paused=stop

func _on_timer_timeout() -> void:
	producing=false
	GameState.power_manager.stop_production(self)
	production_timer.stop()
#endregion

#region ItemManagement
func can_accept_item(_tile_name:String,item_type:GameConstants.ITEM_TYPE,_from_dir:GameConstants.DIRECTION):
	return item_type==GameConstants.ITEM_TYPE.coal
#endregion

#region Actions
func destroy():
	super.destroy()
	GameState.power_manager.stop_production(self)
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	preview_image=preload("res://assets/textures/buildings/coal_generator.png")
	size=Vector2(2,2)
	special_tiles={
		"input":{"position":Vector2(0,0),"type":"input"}
	}
	controller_position=Vector2(1,0)

func _process(delta: float) -> void:
	if (destroyed): return
	super._process(delta)
	if (special_tile_lookup["input"].has_accepted_item()):
		try_start_production()
#endregion

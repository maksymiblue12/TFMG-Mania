class_name CoalGenerator
extends BaseMultiTileBuilding

const SCREEN=preload("res://tiles/generators/coal_generator/coal_screen.tscn")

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
	var item=special_tile_lookup["input"].pop_accepted_item()
	start_production(item)

func start_production(item:GameConstants.ITEM_TYPE):
	producing=true
	GameState.power_manager.start_production(self,get_power_for_recipe(item),self.pause_production)
	production_timer.start(2)

func pause_production(stop:bool):
	production_timer.paused=stop

func _on_timer_timeout() -> void:
	producing=false
	GameState.power_manager.stop_production(self)
	production_timer.stop()
#endregion

#region RecipeManagement
func exists_recipe_for(item_type:GameConstants.ITEM_TYPE):
	for k in GameState.recipe_manager.get_recipes(&"coal_generator"):
		if (GameState.recipe_manager.format_item(k["input"])==item_type):
			return true
	return false

func get_power_for_recipe(item:GameConstants.ITEM_TYPE):
	for k in GameState.recipe_manager.get_recipes(&"coal_generator"):
		if (GameState.recipe_manager.format_item(k["input"])==item):
			return k["power_per_second"]
	assert(false)
#endregion

#region ItemManagement
func can_accept_item(_tile_name:String,item_type:GameConstants.ITEM_TYPE,_from_dir:GameConstants.DIRECTION):
	return exists_recipe_for(item_type)
#endregion

#region Actions
func destroy():
	super.destroy()
	GameState.power_manager.stop_production(self)

func on_interact():
	var s=SCREEN.instantiate()
	s.load_data(self,self.on_close_screen)
	GameState.ui.show_screen(s)

func on_close_screen():
	GameState.ui.hide_screen()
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
	super._process(delta)
	if (special_tile_lookup["input"].has_accepted_item()):
		try_start_production()
#endregion

class_name ItemCreator
extends BaseBuilding

@onready var timer:Timer=$Timer

const SCREEN=preload("res://tiles/debug/item_creator/item_creator_screen.tscn")

var item_type:GameConstants.ITEM_TYPE=GameConstants.ITEM_TYPE.iron

#region Static
static func get_scene():
	return preload("res://tiles/debug/item_creator/item_creator.tscn")

static func get_tile_picker_image():
	return preload("res://assets/textures/buildings/item_creator.png")
#endregion

#region ItemCreation
func _on_timer_timeout():
	for i in GameConstants.DIRECTION.values():
		var t=square.get_direction_neighbours()[i]
		if (t and t.has_tile and t.tile.has_component("item_acceptor")):
			t.tile.try_accept_item(item_type,i)
#endregion

#region Actions
func on_interact():
	var s=SCREEN.instantiate()
	s.load_data(item_type,timer.wait_time,self.on_close_screen)
	GameState.ui.show_screen(s)

func on_close_screen(new_item_type:GameConstants.ITEM_TYPE,new_frequence:float):
	item_type=new_item_type
	timer.start(new_frequence)
	GameState.ui.hide_screen()
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	preview_image=preload("res://assets/textures/buildings/item_creator.png")
	components.append("debug")
	components.append("item_creator")
	rotatable=false
#endregion

class_name MultiTileInput
extends ItemAcceptor

var controller:BaseMultiTileBuilding
var special_name:String

#region Static
static func get_scene():
	return preload("res://tiles/machines/helpers/input/input.tscn")

static func get_tile_picker_image():
	return preload("res://assets/textures/buildings/frog.png")
#endregion

#region ItemManagement
func can_accept_item(item_type:GameConstants.ITEM_TYPE,from_dir:GameConstants.DIRECTION):
	return controller.can_accept_item(special_name,item_type,from_dir)
#endregion

#region Actions
func on_interact():
	controller.on_interact()

func on_mouse_enter(enter:bool,interaction:bool):
	if (!controller): return
	if (!enter):
		controller.square.stop_highlight()
	elif (interaction and enter):
		controller.square.highlight(true)

func destroy():
	super.destroy()
	controller.destroy()
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	components.append("multitile_part")
	animate_placement=false

func _ready() -> void:
	super._ready()
	square.mouse_enter.connect(self.on_mouse_enter)
#endregion

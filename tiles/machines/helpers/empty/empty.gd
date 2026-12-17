class_name MultiTileEmpty
extends BaseBuilding

var controller:BaseMultiTileBuilding

#region Static
static func get_scene():
	return preload("res://tiles/machines/helpers/empty/empty.tscn")

static func get_tile_picker_image():
	return preload("res://assets/textures/buildings/frog.png")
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
	if (controller and !controller.destroyed): controller.destroy()
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	components.append("multitile_part")
	components.append("empty")
	animate_placement=false

func _ready() -> void:
	super._ready()
	square.mouse_enter.connect(self.on_mouse_enter)
#endregion

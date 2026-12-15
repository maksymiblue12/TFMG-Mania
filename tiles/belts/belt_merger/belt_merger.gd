class_name BeltMerger
extends ItemInterface

var avaiable_dirs:Array[bool]=[false,false,false,false]
var current_dir:GameConstants.DIRECTION=dir

#region Static
static func get_scene():
	return preload("res://tiles/belts/belt_merger/belt_merger.tscn")

static func get_tile_picker_image():
	return preload("res://assets/textures/buildings/belt_merger.png")
#endregion

#region Helpers
func wants_to_push(from_dir:GameConstants.DIRECTION):
	var t=square.get_direction_neighbours()[from_dir]
	return t and t.has_tile and t.tile.has_component("item_ejector") and t.tile.wants_to_eject()

func update_directions():
	for i in GameConstants.DIRECTION.values():
		avaiable_dirs[i]=i!=dir and i!=current_dir and wants_to_push(i)
#endregion

#region ItemAcceptance
func can_accept_item(_item_type:GameConstants.ITEM_TYPE,from_dir:GameConstants.DIRECTION):
	if (current_dir==dir):
		next_direction()
	return current_dir==GameConstants.OPPOSITE_DIRECTION[from_dir]

func on_item_accepted():
	if (try_set_ejector_item(accepted_item)):
		pop_accepted_item()
		next_direction()
#endregion

#region DirectionManagement
func next_direction():
	update_directions()
	if (avaiable_dirs.all(func (a):return !a)):
		current_dir=dir
		return
	current_dir=GameConstants.NEXT_DIRECTION[current_dir]
	while (!avaiable_dirs[current_dir]):
		current_dir=GameConstants.NEXT_DIRECTION[current_dir]
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	preview_image=preload("res://assets/textures/buildings/belt_merger.png")
	components.append("belt_merger")

func _ready() -> void:
	super._ready()
	next_direction()

func _process(delta: float) -> void:
	super._process(delta)
	if (has_accepted_item()):
		on_item_accepted()
#endregion

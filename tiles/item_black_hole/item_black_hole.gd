class_name ItemBlackHole
extends ItemAcceptor

#region Static
static func get_scene():
	return preload("res://tiles/item_black_hole/item_black_hole.tscn")

static func get_tile_picker_image():
	return preload("res://assets/textures/buildings/item_black_hole.png")
#endregion

#region ItemManagement
func on_item_accepted():
	pop_accepted_item()
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	preview_image=preload("res://assets/textures/buildings/item_black_hole.png")
	components.append("item_black_hole")
	rotatable=false
#endregion

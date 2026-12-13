class_name ItemBlackHole
extends ItemAcceptor

#region ItemManagement
func on_item_accepted():
	pop_accepted_item()
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	scene=preload("res://tiles/item_black_hole/item_black_hole.tscn")
	preview_image=preload("res://assets/textures/buildings/item_black_hole.png")
	components.append("item_black_hole")
	rotatable=false
#endregion

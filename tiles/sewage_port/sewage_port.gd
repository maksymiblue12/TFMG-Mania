class_name SewagePort
extends ItemAcceptor

#region ItemManagement
func on_item_accepted():
	var t=pop_accepted_item()
	GameState.update_money(GameConstants.ITEM_TYPE_TO_VALUE[t])
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	scene=preload("res://tiles/sewage_port/sewage_port.tscn")
	preview_image=preload("res://assets/textures/buildings/sewage_port.png")
	components.append("sewage_port")
	rotatable=false
#endregion

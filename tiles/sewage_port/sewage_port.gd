class_name SewagePort
extends ItemAcceptor

func _init() -> void:
	super._init()
	scene=preload("res://tiles/sewage_port/sewage_port.tscn")
	components.append("sewage_port")
	rotatable=false

func on_item_accepted():
	var t=pop_accepted_item()
	GameState.update_money(GameConstants.ITEM_TYPE_TO_VALUE[t])

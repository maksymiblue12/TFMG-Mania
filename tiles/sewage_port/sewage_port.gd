class_name SewagePort
extends ItemAcceptor

func _init() -> void:
	super._init()
	scene=preload("res://tiles/sewage_port/sewage_port.tscn")
	components.append("sewage_port")
	rotatable=false

func on_item_accepted():
	pop_accepted_item()

class_name BeltItem
extends Node2D

var item_type:GameConstants.ITEM_TYPE
var offset:float=0
var distance_to_next:float

func create(_item_type:GameConstants.ITEM_TYPE,_visible:bool) -> void:
	item_type=_item_type
	visible=_visible
	$Sprite2D.texture=GameConstants.ITEM_TYPE_TO_TEXTURE[item_type]

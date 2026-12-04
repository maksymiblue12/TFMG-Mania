extends Node

var SQUARE_SIZE=Vector2(100,100)

enum DIRECTION {LEFT,UP,RIGHT,DOWN}
var OPPOSITE_DIRECTION={
	DIRECTION.LEFT:DIRECTION.RIGHT,
	DIRECTION.UP:DIRECTION.DOWN,
	DIRECTION.RIGHT:DIRECTION.LEFT,
	DIRECTION.DOWN:DIRECTION.UP
}
var DIRECTION_TO_VECTOR={
	DIRECTION.LEFT:Vector2.LEFT,
	DIRECTION.UP:Vector2.DOWN,
	DIRECTION.RIGHT:Vector2.RIGHT,
	DIRECTION.DOWN:Vector2.UP
}
var DIRECTION_TO_ROTATION={
	DIRECTION.LEFT:270,
	DIRECTION.UP:0,
	DIRECTION.RIGHT:90,
	DIRECTION.DOWN:180
}
var PREVIOUS_DIRECTION={
	DIRECTION.LEFT:DIRECTION.DOWN,
	DIRECTION.UP:DIRECTION.LEFT,
	DIRECTION.RIGHT:DIRECTION.UP,
	DIRECTION.DOWN:DIRECTION.RIGHT
}
var NEXT_DIRECTION={
	DIRECTION.LEFT:DIRECTION.UP,
	DIRECTION.UP:DIRECTION.RIGHT,
	DIRECTION.RIGHT:DIRECTION.DOWN,
	DIRECTION.DOWN:DIRECTION.LEFT
}

enum ITEM_TYPE {NONE,raw_iron,iron,raw_copper,copper,raw_gold,gold,coal}
var ITEM_TYPE_TO_ID={}
var STRING_TO_ITEM_TYPE={}
var ITEM_TYPE_TO_TEXTURE={}
var ITEM_TYPE_TO_VALUE={}

func register_item(type,id,string,asset,cost):
	ITEM_TYPE_TO_ID[type]=id
	STRING_TO_ITEM_TYPE[string]=type
	ITEM_TYPE_TO_TEXTURE[type]=asset
	ITEM_TYPE_TO_VALUE[type]=cost

func _init() -> void:
	register_item(ITEM_TYPE.iron,0,"iron",preload("res://assets/textures/items/iron.png"),10)
	register_item(ITEM_TYPE.raw_iron,1,"raw_iron",preload("res://assets/textures/items/raw_iron.png"),10)
	register_item(ITEM_TYPE.copper,2,"copper",preload("res://assets/textures/items/copper.png"),10)
	register_item(ITEM_TYPE.raw_copper,3,"raw_copper",preload("res://assets/textures/items/raw_copper.png"),10)
	register_item(ITEM_TYPE.gold,4,"gold",preload("res://assets/textures/items/gold.png"),10)
	register_item(ITEM_TYPE.raw_gold,5,"raw_gold",preload("res://assets/textures/items/raw_gold.png"),10)
	register_item(ITEM_TYPE.coal,6,"coal",preload("res://assets/textures/items/coal.png"),10)


enum TOOL_TYPE {interact,place,destroy}

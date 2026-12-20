extends Node

const SQUARE_SIZE=Vector2(100,100)
const WORLD_HALF_SIZE=Vector2(10000,10000)

enum TOOL_TYPE {interact,place,destroy}

#region Direction
enum DIRECTION {LEFT,UP,RIGHT,DOWN}
const OPPOSITE_DIRECTION={
	DIRECTION.LEFT:DIRECTION.RIGHT,
	DIRECTION.UP:DIRECTION.DOWN,
	DIRECTION.RIGHT:DIRECTION.LEFT,
	DIRECTION.DOWN:DIRECTION.UP
}
const DIRECTION_TO_VECTOR={
	DIRECTION.LEFT:Vector2.LEFT,
	DIRECTION.UP:Vector2.DOWN,
	DIRECTION.RIGHT:Vector2.RIGHT,
	DIRECTION.DOWN:Vector2.UP
}
const DIRECTION_TO_ROTATION={
	DIRECTION.LEFT:270,
	DIRECTION.UP:0,
	DIRECTION.RIGHT:90,
	DIRECTION.DOWN:180
}
const PREVIOUS_DIRECTION={
	DIRECTION.LEFT:DIRECTION.DOWN,
	DIRECTION.UP:DIRECTION.LEFT,
	DIRECTION.RIGHT:DIRECTION.UP,
	DIRECTION.DOWN:DIRECTION.RIGHT
}
const NEXT_DIRECTION={
	DIRECTION.LEFT:DIRECTION.UP,
	DIRECTION.UP:DIRECTION.RIGHT,
	DIRECTION.RIGHT:DIRECTION.DOWN,
	DIRECTION.DOWN:DIRECTION.LEFT
}
#endregion

#region ItemType
enum ITEM_TYPE {NONE,raw_iron,iron,coal,raw_copper,copper,raw_gold,gold,bronze,steel,}
var ITEM_TYPE_TO_ID={}
var ITEM_TYPE_WITH_ANY_TO_ID={}
var STRING_TO_ITEM_TYPE={}
var ITEM_TYPE_TO_TEXTURE={}
var ITEM_TYPE_TO_VALUE={}

func register_item(type,id,string,asset,cost):
	ITEM_TYPE_TO_ID[type]=id
	STRING_TO_ITEM_TYPE[string]=type
	ITEM_TYPE_TO_TEXTURE[type]=asset
	ITEM_TYPE_TO_VALUE[type]=cost

func create_item_type_with_any():
	ITEM_TYPE_WITH_ANY_TO_ID["any"]=0
	for k in ITEM_TYPE_TO_ID:
		ITEM_TYPE_WITH_ANY_TO_ID[STRING_TO_ITEM_TYPE.find_key(k)]=ITEM_TYPE_TO_ID[k]+1

func register_items():
	register_item(ITEM_TYPE.raw_iron,0,"raw_iron",preload("res://assets/textures/items/raw_iron.png"),5)
	register_item(ITEM_TYPE.iron,1,"iron",preload("res://assets/textures/items/iron.png"),15)
	register_item(ITEM_TYPE.coal,2,"coal",preload("res://assets/textures/items/coal.png"),5)
	register_item(ITEM_TYPE.raw_copper,3,"raw_copper",preload("res://assets/textures/items/raw_copper.png"),7)
	register_item(ITEM_TYPE.copper,4,"copper",preload("res://assets/textures/items/copper.png"),20)
	register_item(ITEM_TYPE.raw_gold,5,"raw_gold",preload("res://assets/textures/items/raw_gold.png"),10)
	register_item(ITEM_TYPE.gold,6,"gold",preload("res://assets/textures/items/gold.png"),25)
	register_item(ITEM_TYPE.bronze,7,"bronze",preload("res://assets/textures/items/bronze.png"),32)
	register_item(ITEM_TYPE.steel,8,"steel",preload("res://assets/textures/items/steel.png"),32)
	create_item_type_with_any()
#endregion

#region Lifecycle
func _init() -> void:
	register_items()
#endregion

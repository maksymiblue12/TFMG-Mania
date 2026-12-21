class_name BaseMultiTileBuilding
extends Building

var size:Vector2
var special_tiles:Dictionary
var controller_position:Vector2=Vector2(0,0)

var special_tile_lookup:Dictionary={}
var tiles=[]

#region Helpers
func rotate_pos(pos:Vector2):
	if (get_direction()==GameConstants.DIRECTION.RIGHT): return pos
	if (get_direction()==GameConstants.DIRECTION.LEFT): return pos*Vector2(-1,1)
	if (get_direction()==GameConstants.DIRECTION.UP): return Vector2(-pos.y,-pos.x)
	if (get_direction()==GameConstants.DIRECTION.DOWN): return Vector2(pos.y,pos.x)

func can_place_at(sq:Square):
	for x in range(size.x):
		for y in range(size.y):
			var offset=Vector2(x,y)
			var sq2=sq.get_square_relative(rotate_pos(offset))
			if (!sq2): return false
			if (sq2.has_tile): return false
	return true
#endregion

#region ItemManagement
func can_accept_item(_tile_name:String,_item_type:GameConstants.ITEM_TYPE,_from_dir:GameConstants.DIRECTION):
	return true

func on_item_ejected(_tile_name:String):
	pass
#endregion

#region Highlighting
func highlight_preview():
	var pos=rotate_pos(size)*GameConstants.SQUARE_SIZE/2
	if (get_direction()==GameConstants.DIRECTION.DOWN):
		#pos+=Vector2(-1,0)*GameConstants.SQUARE_SIZE
		pass
	if (get_direction()==GameConstants.DIRECTION.LEFT):
		pos+=Vector2(1,0)*GameConstants.SQUARE_SIZE#+Vector2(0,-1)*GameConstants.SQUARE_SIZE
	if (get_direction()==GameConstants.DIRECTION.UP):
		pos+=Vector2(1,1)*GameConstants.SQUARE_SIZE#+Vector2(1,0)*GameConstants.SQUARE_SIZE
	preview_square.set_image(preview_image,pos,dir)
#endregion

#region Actions
func destroy():
	super.destroy()
	for b in tiles:
		if (!b.destroyed): b.destroy()
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	components.append("multitile")

func _ready() -> void:
	super._ready()
	sprite.position=rotate_pos(size)*GameConstants.SQUARE_SIZE/2
	var special={}
	for k in special_tiles.keys():
		var v=special_tiles[k]
		special[v["position"]]={"name":k,"type":v["type"]}

	var sq=square.get_square_relative(rotate_pos(controller_position))
	if (get_direction()==GameConstants.DIRECTION.DOWN):
		sprite.position+=Vector2.ZERO
	if (get_direction()==GameConstants.DIRECTION.LEFT):
		sprite.position+=Vector2(1,0)*GameConstants.SQUARE_SIZE
	if (get_direction()==GameConstants.DIRECTION.UP):
		sprite.position+=Vector2(1,1)*GameConstants.SQUARE_SIZE
	sq.set_tile(self,true)

	for x in range(size.x):
		for y in range(size.y):
			var offset=Vector2(x,y)-controller_position
			if (offset==Vector2.ZERO): continue
			sq=square.get_square_relative(rotate_pos(offset))
			var t=MultiTileEmpty.new().get_copy()
			if (Vector2(x,y) in special):
				var dt=special[Vector2(x,y)]
				if (dt["type"]=="input"):
					t=MultiTileInput.new().get_copy()
					special_tile_lookup[dt["name"]]=t
				elif (dt["type"]=="output"):
					t=MultiTileOutput.new().get_copy()
					special_tile_lookup[dt["name"]]=t
				t.special_name=dt["name"]
			t.controller=self
			t.dir=get_direction()
			tiles.append(t)
			sq.set_tile(t)
#endregion

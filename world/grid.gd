class_name Grid
extends Node2D

const SQUARE=preload("res://world/square.tscn")

var grid_id=1
var grids:Dictionary={}

#region Helpers
func get_square(_id,x,y):
	return grids[_id][Vector2i(x,y)]

func get_square_or_null(_id,x,y):
	return grids[_id].get(Vector2i(x,y))
#endregion

#region Creation
func create_grid(start:Vector2,width:int,height:int):
	grids[grid_id]={"size":Vector2(width,height),"bounds":Rect2(start,Vector2(width,height)*GameConstants.SQUARE_SIZE),"selected":Vector2i.ZERO}
	grids[grid_id]["center"]=grids[grid_id]["bounds"].get_center()
	for i in range(width):
		for j in range(height):
			create_square(start,i,j,grid_id)
	grid_id+=1

func create_square(start,x,y,_id):
	var s=SQUARE.instantiate()
	add_child(s)
	s.create(self,x,y,_id)
	s.global_position=start+Vector2(x,y)*GameConstants.SQUARE_SIZE
	grids[_id][Vector2i(x,y)]=s
#endregion

#region Lifecycle
func _ready() -> void:
	create_grid(Vector2.ZERO,10,10)

func _input(event: InputEvent) -> void:
	if (!visible): return
	if (event is InputEventMouseMotion):
		for k in grids.keys():
			var v=grids[k]
			var mouse_pos=get_global_mouse_position()
			if (!v["bounds"].has_point(mouse_pos) or GameState.showing_screen):
				v[v["selected"]]._on_mouse_exited()
				continue
			var pos=Vector2i((mouse_pos-v["bounds"].position)/GameConstants.SQUARE_SIZE)
			if (v["selected"]!=pos):
				v[v["selected"]]._on_mouse_exited()
			v[pos]._on_mouse_entered()
			v["selected"]=pos
#endregion

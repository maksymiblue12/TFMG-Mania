class_name BeltPath
extends Node2D

#region Variables
const BELT_ITEM=preload("res://systems/belt_path/belt_item.tscn")

var _id:int

var curve:Curve2D
var line:Line2D
var SHOW_LINE:bool=false
var grid_connected:bool=false

var segments:Array[BasicBelt]=[]

var items:Array[BeltItem]=[]
var wants_to_push:bool=false

var length:float=0.0
var speed:float=100.0
var speed_modifier:float=1.0
var item_spacing:float=30.0

var isolated:bool=false
#endregion

#region Helpers
func get_speed():
	return speed*speed_modifier

func set_speed(new_speed:float):
	speed=new_speed
	for s in segments:
		s.calculate_animation_speed(get_speed())

func get_distance_to_last():
	if (items.is_empty()):
		return length
	return items[-1].offset

func update_debug_line():
	line.points=curve.get_baked_points()

func on_visibility_changed():
	if (segments.is_empty()): return
	for i in items:
		i.visible=segments[0].square.grid.visible
#endregion

#region BeltAddition
func add_belt(belt:BasicBelt):
	if (isolated): return false
	belt.belt_path=self
	if (!segments.is_empty()):
		segments[-1].disable_ejector()
		belt.disable_acceptor()
	else:
		belt.ejector_active=true
		belt.acceptor_active=true
	segments.append(belt)
	belt.start_curve_index=curve.point_count
	belt.calculate_animation_speed(get_speed())
	for i in belt.get_points_for_path():
		curve.add_point(i)
	belt.end_curve_index=curve.point_count-1
	length=curve.get_baked_length()
	update_debug_line()
	if (!grid_connected):
		belt.square.grid.visibility_changed.connect(self.on_visibility_changed)
		grid_connected=true
	return true

func add_belt_before(belt:BasicBelt):
	if (isolated): return false
	belt.belt_path=self
	if (!segments.is_empty()): segments[0].acceptor_active=false
	segments.insert(0,belt)
	belt.start_curve_index=0
	belt.calculate_animation_speed(get_speed())
	var old_l=length
	var p=belt.get_points_for_path()
	p.reverse()
	belt.end_curve_index=p.size()
	var j=-1
	for i in p:
		j+=1
		curve.add_point(i,Vector2.ZERO,Vector2.ZERO,0)
	belt.start_curve_index=j
	for b in segments.slice(1):
		b.start_curve_index+=j
		b.end_curve_index+=j
	length=curve.get_baked_length()
	var l_diff=length-old_l
	for i in items:
		i.offset+=l_diff
	update_debug_line()
	if (!grid_connected):
		belt.square.grid.visibility_changed.connect(self.on_visibility_changed)
		grid_connected=true
	return true
#endregion

#region BeltRemoval
func remove_from_front(belt:BasicBelt):
	segments.pop_back()
	var mx_offset=curve.get_closest_offset(curve.get_point_position(belt.start_curve_index))
	var n=0
	for i in items:
		if (i.offset>=mx_offset):
			i.queue_free()
			n+=1
	if (n==items.size()):
		items=[]
	else:
		items=items.slice(n)
	for i in range(belt.end_curve_index-belt.start_curve_index+1):
		curve.remove_point(belt.end_curve_index-i)
	length=curve.get_baked_length()
	update_debug_line()

func remove_from_back(belt:BasicBelt):
	segments.pop_front()
	var mn_offset=curve.get_closest_offset(curve.get_point_position(belt.end_curve_index))
	var n=0
	for i in items:
		if (i.offset<=mn_offset):
			i.queue_free()
			n+=1
		else:
			i.offset-=mn_offset
	if (n==items.size()):
		items=[]
	else:
		items=items.slice(0,items.size()-n)
	for i in range(belt.end_curve_index):
		curve.remove_point(0)
	for s in segments:
		s.start_curve_index-=belt.end_curve_index+1
		s.end_curve_index-=belt.end_curve_index+1
	length=curve.get_baked_length()
	update_debug_line()
#endregion

#region BeltConnection
func merge(other:BeltPath):
	if (other._id==_id or other.isolated): return
	for s in other.segments:
		add_belt(s)
	for i in other.items:
		i.reparent(self)
		i.offset+=length
	items=other.items+items
	GameState.belt_manager.remove_path(other)
	update_debug_line()

func split(belt:BasicBelt):
	var i=segments.find(belt)
	if (i==0):
		if (segments.size()==1):
			GameState.belt_manager.remove_path(self)
			return
		remove_from_back(belt)
		return
	elif (i==segments.size()-1):
		remove_from_front(belt)
		return

	var front=segments.slice(i+1)
	var back=segments.slice(0,i)

	var front_path=GameState.belt_manager.new_belt_path(front[0])
	var back_path=GameState.belt_manager.new_belt_path(back[0])

	var s=curve.get_closest_offset(curve.get_point_position(belt.start_curve_index))
	var e=curve.get_closest_offset(curve.get_point_position(belt.end_curve_index))
	for it in items:
		if (it.offset<s):
			it.reparent(back_path)
			back_path.items.append(it)
		elif (it.offset>e):
			it.offset-=e
			it.reparent(front_path)
			front_path.items.append(it)

	for j in range(1,front.size()):
		front_path.add_belt(front[j])
	for j in range(1,back.size()):
		back_path.add_belt(back[j])
	GameState.belt_manager.remove_path(self)
#endregion

#region ItemManagement
func try_add_item(item_type:GameConstants.ITEM_TYPE):
	if (can_add_item()):
		add_item(item_type)
		return true
	return false

func can_add_item():
	return get_distance_to_last()>=item_spacing or items.is_empty()

func add_item(item_type:GameConstants.ITEM_TYPE):
	var item:BeltItem=BELT_ITEM.instantiate()
	add_child(item)
	item.create(item_type,segments[0].square.grid.visible)
	items.append(item)

func on_ejected_item():
	var it=items.pop_front()
	it.queue_free()
	wants_to_push=false

func move_items(delta:float):
	if (items.is_empty()): return

	var move=get_speed()*delta
	for i in range(items.size()):
		var item=items[i]
		var max_offset:float

		if (i==0):
			max_offset=length
		else:
			max_offset=items[i-1].offset-item_spacing

		item.offset=minf(item.offset+move,max_offset)

	for item in items:
		item.position=curve.sample_baked(item.offset)

	wants_to_push=floor(length-items[0].offset)<=1
	if (wants_to_push):
		segments[-1].try_set_ejector_item(items[0].item_type)
#endregion

#region Lifecycle
func _ready() -> void:
	curve=Curve2D.new()
	line=Line2D.new()
	add_child(line)
	if (SHOW_LINE):
		line.default_color=Color(0.017, 1.0, 0.0, 1.0)
	else:
		line.default_color=Color(0,0,0,0)
	line.z_index=10
	update_debug_line()

func _process(delta: float) -> void:
	move_items(delta)
#endregion

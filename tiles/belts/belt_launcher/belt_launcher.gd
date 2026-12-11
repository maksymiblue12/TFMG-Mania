class_name BeltLauncher
extends BasicBelt

var target:BaseBuilding
var target_square_distance:int=3

func _init() -> void:
	super._init()
	scene=preload("res://tiles/belts/belt_launcher/belt_launcher.tscn")
	preview_image=preload("res://assets/textures/buildings/belt_launcher_start.png")
	components.append("belt_launcher")
	target=BeltLauncherEnd.new().get_copy()
	ejector_active=false

func _ready() -> void:
	super._ready()
	var s=square.get_square_relative(GameConstants.DIRECTION_TO_VECTOR[get_direction()]*target_square_distance*Vector2(0,-1))
	s.set_tile(target)
	GameState.belt_manager.on_belt_launcher_added(self)
	belt_path.speed_modifier=3
	belt_path.add_belt(target)
	belt_path.isolated=true

func calculate_animation_speed(_item_speed:float):
	pass

func calculate_function(target_dist,max_height):
	return func (x): return -(4*max_height/(target_dist**2))*x**2+(4*max_height/target_dist)*x

func get_points_for_path():
	var d=get_center().distance_to(target.get_center())
	var offset=GameConstants.DIRECTION_TO_VECTOR[GameConstants.PREVIOUS_DIRECTION[get_direction()]]
	var forward=GameConstants.DIRECTION_TO_VECTOR[get_direction()]
	var f=calculate_function(d,50)
	var points=[get_direction_side(GameConstants.OPPOSITE_DIRECTION[get_direction()])]
	for i in range(0,d,5):
		var pos=get_center()+forward*i*Vector2(0,-1)+offset*f.call(i)
		points.append(pos)
	return points

func can_accept_item(_item_type:GameConstants.ITEM_TYPE,_from_dir:GameConstants.DIRECTION):
	if (belt_path.items.is_empty()): return true
	return belt_path.items[-1].offset>belt_path.curve.get_closest_offset(belt_path.curve.get_point_position(belt_path.curve.point_count-3))

func can_place_at(sq:Square):
	var s=sq.get_square_relative(GameConstants.DIRECTION_TO_VECTOR[get_direction()]*target_square_distance*Vector2(0,-1))
	return s and !s.has_tile

func highlight_preview(sq:Square):
	super.highlight_preview(sq)
	var s=sq.get_square_relative(GameConstants.DIRECTION_TO_VECTOR[get_direction()]*target_square_distance*Vector2(0,-1))
	target.highlight_preview(s)

func stop_preview(sq:Square):
	for i in range(1,target_square_distance):
		var s=sq.get_square_relative(GameConstants.DIRECTION_TO_VECTOR[get_direction()]*i*Vector2(0,-1))
		if (s): s.stop_highlight()

func preview_input(event:InputEvent):
	if (event.is_action_pressed("adjust_tile")):
		target_square_distance+=1
		GameState.rotated_tile_to_place.emit()

func copy_to(tile):
	super.copy_to(tile)
	tile.target_square_distance=target_square_distance

class_name BeltLauncher
extends BasicBelt

var target:BeltLauncherEnd
var target_square_distance:int=3

#region Static
static func get_scene():
	return preload("res://tiles/belts/belt_launcher/belt_launcher.tscn")

static func get_tile_picker_image():
	return preload("res://assets/textures/buildings/belt_launcher_start.png")
#endregion

#region Helpers
func can_place_at(sq:Square):
	var s=sq.get_square_relative(GameConstants.DIRECTION_TO_VECTOR[get_direction()]*target_square_distance*Vector2(1,-1))
	return s and !s.has_tile

func calculate_animation_speed(_item_speed:float):
	pass

func calculate_function(target_dist,max_height):
	return func (x): return -(4*max_height/(target_dist**2))*x**2+(4*max_height/target_dist)*x

func get_points_for_path():
	var d=get_center().distance_to(target.get_center())
	#var offset=GameConstants.DIRECTION_TO_VECTOR[GameConstants.PREVIOUS_DIRECTION[get_direction()]]
	var forward=GameConstants.DIRECTION_TO_VECTOR[get_direction()]
	#var f=calculate_function(d,50)
	var points=[get_direction_side(GameConstants.OPPOSITE_DIRECTION[get_direction()])]
	for i in range(0,d,5):
		var pos=get_center()+forward*i*Vector2(0,-1)#+offset*f.call(i)
		points.append(pos)
	return points
#endregion

#region ItemAcceptance
func can_accept_item(_item_type:GameConstants.ITEM_TYPE,_from_dir:GameConstants.DIRECTION):
	if (belt_path.items.is_empty()): return true
	return belt_path.items.size()<3
	# return belt_path.items[-1].offset>belt_path.curve.get_closest_offset(belt_path.curve.get_point_position(belt_path.curve.point_count-3))
#endregion

#region Copy
func copy_to(tile):
	super.copy_to(tile)
	tile.target_square_distance=target_square_distance
#endregion

#region Highlighting
func highlight_preview():
	super.highlight_preview()
	var s=preview_square.get_square_relative(GameConstants.DIRECTION_TO_VECTOR[get_direction()]*target_square_distance*Vector2(1,-1))
	target.set_highlight_square(s)

func stop_preview():
	super.stop_preview()
	target.stop_preview()

func preview_input(event:InputEvent):
	if (event.is_action_pressed("decrease_distance")):
		target_square_distance=max(2,target_square_distance-1)
		GameState.reload_preview()
	elif (event.is_action_pressed("increase_distance")):
		target_square_distance=min(5,target_square_distance+1)
		GameState.reload_preview()
#endregion

#region Actions
func on_set_current_tile():
	GameState.ui.set_placement_info("V - decrease target distance  B - increase target distance")
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	preview_image=preload("res://assets/textures/buildings/belt_launcher_start.png")
	components.append("belt_launcher")
	target=BeltLauncherEnd.new().get_copy()
	ejector_active=false

func _ready() -> void:
	super._ready()
	var s=square.get_square_relative(GameConstants.DIRECTION_TO_VECTOR[get_direction()]*target_square_distance*Vector2(1,-1))
	target.dir=dir
	s.set_tile(target)
	GameState.belt_manager.on_belt_launcher_added(self)
	belt_path.speed_modifier=3
	belt_path.add_belt(target)
	belt_path.isolated=true
#endregion

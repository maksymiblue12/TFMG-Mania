extends Camera2D

@export var zoom_in_amount:float=0.5
@export var zoom_out_amount:float=1.1
@export var max_zoom_out_level:int=16*3
@export var max_zoom_in_level:int=5
@export var staring_zoom_out_level:int=6
@export var staring_position:Vector2=Vector2(576.0,324.0)

var zoom_level:int=0

func _init() -> void:
	zoom=Vector2(1/pow(zoom_out_amount,staring_zoom_out_level),1/pow(zoom_out_amount,staring_zoom_out_level))
	position=staring_position
	limit_left=-int(GameConstants.WORLD_HALF_SIZE.x)
	limit_right=int(GameConstants.WORLD_HALF_SIZE.x)
	limit_top=int(-GameConstants.WORLD_HALF_SIZE.y)
	limit_bottom=int(GameConstants.WORLD_HALF_SIZE.y)

func set_active_grid(grid:Grid):
	position=grid.grids[1]["center"]

func _unhandled_input(event: InputEvent) -> void:
	if (GameState.showing_screen): return
	if (event is InputEventMouseMotion):
		if (Input.is_action_pressed("mouse_right")):
			position-=event.screen_relative*Vector2(1/zoom.x,1/zoom.y)
	elif (event is InputEventMouseButton):
		if (event.button_index==MOUSE_BUTTON_WHEEL_UP and event.pressed):
			if (zoom.x<1):
				zoom*=zoom_out_amount
			else:
				if (zoom.x>zoom_in_amount*(max_zoom_in_level+1)): return
				zoom+=Vector2(zoom_in_amount,zoom_in_amount)
			zoom_level+=1
		elif (event.button_index==MOUSE_BUTTON_WHEEL_DOWN and event.pressed):
			if (zoom.x<=1):
				if (zoom.x<(1/zoom_out_amount**(max_zoom_out_level+1))): return
				zoom/=zoom_out_amount
			else:
				zoom-=Vector2(zoom_in_amount,zoom_in_amount)
			zoom_level-=1
		elif (event.button_index==MOUSE_BUTTON_MIDDLE):
			position=staring_position
			zoom=Vector2(1/pow(zoom_out_amount,staring_zoom_out_level),1/pow(zoom_out_amount,staring_zoom_out_level))
			zoom_level=0

func _process(_delta: float) -> void:
	if (GameState.showing_screen): return
	var movement=Input.get_vector("camera_left","camera_right","camera_up","camera_down")
	position+=movement*5

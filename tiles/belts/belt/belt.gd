class_name Belt
extends BasicBelt

func _init() -> void:
	super._init()
	scene=preload("res://tiles/belts/belt/belt.tscn")
	preview_image=preload("res://assets/textures/buildings/belt.png")
	components.append("belt")

func get_points_for_path():
	return [get_direction_side(GameConstants.OPPOSITE_DIRECTION[dir]),get_center(),get_direction_side(dir)]

func _ready() -> void:
	super._ready()
	block_all_acceptor_directions()
	blocked_acceptor_directions[GameConstants.OPPOSITE_DIRECTION[dir]]=false
	GameState.belt_manager.on_belt_added(self)

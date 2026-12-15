class_name BeltLauncherEnd
extends BasicBelt

#region Static
static func get_scene():
	return preload("res://tiles/belts/belt_launcher/belt_launcher_end.tscn")

static func get_tile_picker_image():
	return preload("res://assets/textures/buildings/frog.png")
#endregion

#region Helpers
func calculate_animation_speed(_item_speed:float):
	pass

func get_points_for_path():
	return [get_center(),get_direction_side(get_direction())]
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	preview_image=preload("res://assets/textures/buildings/belt_launcher_end.png")
	components.append("belt_launcher_end")
	acceptor_active=false
#endregion

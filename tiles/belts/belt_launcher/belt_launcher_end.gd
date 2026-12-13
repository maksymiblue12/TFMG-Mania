class_name BeltLauncherEnd
extends BasicBelt

#region Helpers
func calculate_animation_speed(_item_speed:float):
	pass

func get_points_for_path():
	return [get_center(),get_direction_side(get_direction())]
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	scene=preload("res://tiles/belts/belt_launcher/belt_launcher_end.tscn")
	preview_image=preload("res://assets/textures/buildings/belt_launcher_end.png")
	components.append("belt_launcher_end")
	acceptor_active=false
#endregion

class_name BasicBelt
extends ItemInterface

#region Variables
const FROG=preload("res://assets/textures/buildings/frog.png")
const NORMAL=preload("res://assets/textures/buildings/belt.png")

var belt_path:BeltPath
var start_curve_index:int=0
var end_curve_index:int=0
#endregion

#region Helpers
func calculate_animation_speed(item_speed:float):
	var anim_speed:float=item_speed/sprite.texture.get_size().y
	(sprite.material as ShaderMaterial).set_shader_parameter("speed",anim_speed)

func get_points_for_path():
	assert(false,"Not Implemented")
#endregion

#region ItemManagement
func can_accept_item(_item_type:GameConstants.ITEM_TYPE,_from_dir:GameConstants.DIRECTION):
	return belt_path.can_add_item()

func on_item_accepted():
	belt_path.add_item(pop_accepted_item())

func on_item_ejected():
	belt_path.on_ejected_item()
#endregion

#region Copy
func copy_to(tile):
	super.copy_to(tile)
	tile.belt_path=belt_path
#endregion

#region Actions
func destroy():
	super.destroy()
	belt_path.split(self)
#endregion

#region EasterEggs
func toggle_frog(on:bool):
	if (on):
		(sprite.material as ShaderMaterial).set_shader_parameter("border_size",0)
		sprite.texture=FROG
	else:
		(sprite.material as ShaderMaterial).set_shader_parameter("border_size",13)
		sprite.texture=NORMAL
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	components.append("basic_belt")

func _ready() -> void:
	super._ready()
	GameState.easter_eggs.frog_belt.connect(self.toggle_frog)
	if (GameState.easter_eggs.frog_belts_on):
		toggle_frog(true)
#endregion

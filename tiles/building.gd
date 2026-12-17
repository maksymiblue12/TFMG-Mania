class_name Building
extends Node2D

#region Variables
@onready var sprite:Sprite2D=$CanvasGroup/Sprite2D
@onready var canvas_group:CanvasGroup=$CanvasGroup

var components:PackedStringArray=PackedStringArray()

var preview_image:Texture2D
var preview_square:Square

var square:Square
var dir:GameConstants.DIRECTION=GameConstants.DIRECTION.UP
var rotatable:bool=true

var animate_placement:bool=true
var just_placed:bool=true
var destroyed:bool=false
#endregion

#region Static
static func get_scene():
	assert(false,"not implemented")

static func get_tile_picker_image():
	assert(false,"not implemented")
#endregion

#region Helpers
func get_direction():
	return dir

func rotate_tile():
	if (!rotatable): return
	dir=GameConstants.NEXT_DIRECTION[dir]

func update_sprite_direction():
	sprite.position=GameConstants.SQUARE_SIZE/2
	sprite.rotation_degrees=GameConstants.DIRECTION_TO_ROTATION[dir]

func can_place_at(_sq:Square):
	return true

func has_component(c:String):
	return components.has(c)
#endregion

#region Copy
func copy_to(tile):
	tile.dir=dir

func get_copy():
	var b=get_scene().instantiate()
	copy_to(b)
	return b
#endregion

#region Highlighting
func set_highlight_square(sq:Square):
	if (preview_square): stop_preview()
	if (!sq): return
	preview_square=sq
	highlight_preview()

func highlight_preview():
	preview_square.set_image(preview_image,GameConstants.SQUARE_SIZE/2,get_direction())

func stop_preview():
	if (!preview_square): return
	preview_square.set_image(null,Vector2.ZERO,GameConstants.DIRECTION.UP)

func preview_input(_event:InputEvent):
	pass
#endregion

#region Actions
func on_interact():
	pass

func on_set_current_tile():
	GameState.ui.set_placement_info("")

func destroy():
	destroyed=true
	square.on_tile_removed()
	(canvas_group.material as ShaderMaterial).set_shader_parameter("color",Vector3(1.0,0.0,0.0))
	var tween=create_tween()
	tween.tween_property((canvas_group.material as ShaderMaterial),"shader_parameter/progress",1.0,0.4)
	tween.tween_callback(queue_free)
	tween.play()
#endregion

#region Lifecycle
func _init() -> void:
	pass

func _ready() -> void:
	update_sprite_direction()
	canvas_group.material=canvas_group.material.duplicate()
	canvas_group.fit_margin=0
	canvas_group.clear_margin=0
	if (just_placed):
		just_placed=false
		if (!animate_placement): return
		(canvas_group.material as ShaderMaterial).set_shader_parameter("progress",1.0)
		(canvas_group.material as ShaderMaterial).set_shader_parameter("color",Vector3(0.1,1.0,0.0))
		var tween=create_tween()
		tween.tween_property((canvas_group.material as ShaderMaterial),"shader_parameter/progress",0.0,0.4)
		tween.play()

func _process(_delta: float) -> void:
	pass
#endregion

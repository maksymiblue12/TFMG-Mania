class_name TrainOutput
extends BaseMultiTileBuilding

@onready var item_preview:Sprite2D=$CanvasGroup/Sprite2D/ItemPreview
@onready var label:Label=$CanvasGroup/Sprite2D/Label

var output_item:GameConstants.ITEM_TYPE=GameConstants.ITEM_TYPE.coal
var output_item_amount:int=10

#region Static
static func get_scene():
	return preload("res://tiles/train_output_container/train_output.tscn")

static func get_tile_picker_image():
	return preload("res://assets/textures/buildings/frog.png")
#endregion

#region Helpers
func get_direction():
	return GameConstants.DIRECTION.RIGHT
#endregion

#region ItemManagement
func set_item_output(item_type:GameConstants.ITEM_TYPE,amount:int):
	output_item=item_type
	output_item_amount=amount
	label.text=str(output_item_amount)
	item_preview.texture=GameConstants.ITEM_TYPE_TO_TEXTURE[output_item]
#endregion

#region Lifecycle
func _init() -> void:
	super._init()
	preview_image=preload("res://assets/textures/buildings/train_output.png")
	size=Vector2(1,2)
	special_tiles={
		"output":{"position":Vector2(0,1),"type":"output"}
	}
	controller_position=Vector2(0,0)
	rotatable=false

func _ready() -> void:
	super._ready()
	special_tile_lookup["output"].dir=GameConstants.DIRECTION.DOWN
	sprite.material=sprite.material.duplicate()
	(sprite.material as ShaderMaterial).set_shader_parameter("hue",[35,100,205,230,290,330][randi_range(0,5)])
	set_item_output(randi_range(2,GameConstants.ITEM_TYPE.size()-1),10)

func _process(delta: float) -> void:
	super._process(delta)
	var out:MultiTileOutput=special_tile_lookup["output"]
	if (output_item_amount>0 and !out.wants_to_eject()):
		if (out.try_set_ejector_item(output_item)):
			output_item_amount-=1
	label.text=str(output_item_amount+int(out.wants_to_eject()))
#endregion

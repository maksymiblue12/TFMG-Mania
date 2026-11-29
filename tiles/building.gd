class_name Building
extends Node2D

@onready var sprite:Sprite2D=$Sprite2D

var scene:PackedScene
var components:PackedStringArray=PackedStringArray()

var square:Square
var dir:GameConstants.DIRECTION=GameConstants.DIRECTION.UP
var rotatable:bool=true

var cost:int=10

func _init() -> void:
	pass

func _ready() -> void:
	update_sprite_direction()

func get_direction():
	return dir

func rotate_tile():
	if (!rotatable): return
	dir=GameConstants.NEXT_DIRECTION[dir]

func update_sprite_direction():
	sprite.position=GameConstants.SQUARE_SIZE/2
	sprite.rotation_degrees=GameConstants.DIRECTION_TO_ROTATION[dir]

func on_interact():
	pass

func can_place_at(_sq:Square):
	return true

func has_component(c:String):
	return components.has(c)

func copy_to(tile):
	tile.dir=dir

func get_copy():
	var b=scene.instantiate()
	copy_to(b)
	return b

func destroy():
	queue_free()

func _process(_delta: float) -> void:
	pass

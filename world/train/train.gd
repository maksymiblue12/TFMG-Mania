class_name Train
extends Node2D

const LOCOMOTIVE:Texture2D=preload("res://assets/textures/background/locomotive.png")
const WAGON:Texture2D=preload("res://assets/textures/background/wagon.png")

@onready var train_node:Node2D=$Train

var tween:Tween
var train_arrived:bool=false
var train_size:int=1

func _ready() -> void:
	setup_track()
	setup_train([GameConstants.ITEM_TYPE.iron,GameConstants.ITEM_TYPE.coal])

func setup_track():
	var s=GameConstants.WORLD_HALF_SIZE.x/(16*16)+2
	for i in range(-s,s):
		$Track/TileMapLayer.set_cell(Vector2i(i,-2),0,Vector2i(0,0))

func clear_train():
	for c in train_node.get_children():
		c.queue_free()

func add_train_part(idx:int,wagon:bool):
	var s=Sprite2D.new()
	s.texture=(WAGON if wagon else LOCOMOTIVE)
	s.scale=Vector2(32,32)
	train_node.add_child(s)
	s.position=Vector2(-idx*16*18,-355)
	return s

func add_wagon(idx:int,item_type:GameConstants.ITEM_TYPE):
	var s=add_train_part(idx,true)
	var s2=Sprite2D.new()
	s2.texture=GameConstants.ITEM_TYPE_TO_TEXTURE[item_type]
	s2.scale=Vector2(1/3.,1/3.)
	s.add_child(s2)

func get_stop_position():
	return 128+(train_size-1)*16*18.0

func get_outside_position():
	return GameConstants.WORLD_HALF_SIZE.x+500+train_size*16*18.0

func setup_train(items:Array,at_station:bool=false):
	clear_train()
	add_train_part(0,false)
	for i in range(items.size()):
		add_wagon(i+1,items[i])
	train_size=items.size()+1
	train_node.position.x=get_stop_position() if at_station else -get_outside_position()

func reload_train(items:Array):
	setup_train(items,train_arrived)

func animate_train_arrive():
	if (tween and tween.is_running()): return
	tween=create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	train_node.position.x=-get_outside_position()
	tween.tween_property(train_node,"position:x",get_stop_position(),1.3)
	tween.tween_callback(func ():train_arrived=true)
	tween.play()

func animate_train_leave():
	if (tween and tween.is_running()): return
	tween=create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(train_node,"position:x",get_outside_position(),1.3)
	tween.tween_callback(func ():train_arrived=false)
	tween.play()

func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("open_tile_picker")):
		if (train_arrived):
			animate_train_leave()
		else:
			animate_train_arrive()

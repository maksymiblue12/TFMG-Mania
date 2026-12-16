class_name TilePickerContainer
extends MarginContainer

const TAB_CONTAINER=preload("res://world/ui/tile_picker_tab_container.tscn")

var containers={}
var active_container:StringName=&"Main"

func _ready() -> void:
	for k in GameState.tile_states.domains:
		var t:TilePickerTabContainer=TAB_CONTAINER.instantiate()
		t.domain=k
		containers[k]=t
		add_child(t)
	update_containers()

func update_containers():
	for k in containers:
		var v=containers[k]
		v.visible=k==active_container

func set_active_container(domain:StringName):
	active_container=domain
	update_containers()

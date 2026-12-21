class_name TileStateManager
extends Node2D

var tiles={}
var domains={}

func get_tile(tile:StringName):
	return tiles[tile]

func get_domain(domain_name:StringName):
	return domains[domain_name]

func register_tile(tile_name:StringName,scene:GDScript,cost:int,extra_data:Dictionary={}):
	tiles[tile_name]={"scene":scene.get_scene(),"cost":cost,"tile_picker_image":scene.get_tile_picker_image(),"extra":extra_data}

func register_group(domain_name:StringName,group_name:StringName,tile_list:Array[StringName]):
	if (domain_name not in domains):
		domains[domain_name]=[]
	domains[domain_name].append({"name":group_name,"tiles":tile_list})

func register_tiles():
	# Belts
	register_tile(&"belt",Belt,10)
	register_tile(&"belt_corner",BeltCorner,10)
	register_tile(&"belt_corner_left",BeltCorner,10,{"tile_picker":{"function":"flip","flip_h":true}})
	register_tile(&"belt_merger",BeltMerger,10)
	register_tile(&"belt_splitter",BeltSplitter,10)
	register_tile(&"belt_launcher",BeltLauncher,10)

	# Buildings
	register_tile(&"item_black_hole",ItemBlackHole,10)
	register_tile(&"item_creator",ItemCreator,0)
	register_tile(&"sewage_port",SewagePort,10)

	# Machines
	register_tile(&"furnace",Furnace,10)

	# Generators
	register_tile(&"coal_generator",CoalGenerator,10)

	# Internal
	register_tile(&"train_output",TrainOutput,0)

func register_tile_groups():
	var belts:Array[StringName]=[&"belt",&"belt_corner",&"belt_corner_left",&"belt_merger",&"belt_splitter",&"belt_launcher"]
	register_group(&"Main",&"Belts",belts)
	register_group(&"Main",&"Buildings",[&"item_black_hole",&"item_creator",&"sewage_port",&"train_output"])
	register_group(&"Main",&"Machines",[&"furnace"])

	register_group(&"Power",&"Belts",belts)
	register_group(&"Power",&"Buildings",[&"item_black_hole",&"item_creator"])
	register_group(&"Power",&"Generators",[&"coal_generator"])

func _init() -> void:
	register_tiles()
	register_tile_groups()

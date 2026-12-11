class_name TileStateManager
extends Node2D

enum TILES {belt,belt_corner,belt_merger,belt_splitter,belt_launcher,item_black_hole,furnace,sewage_port,item_creator}

var states={
	TILES.belt:{
		"scene":preload("res://tiles/belts/belt/belt.tscn"),
		"cost":10
	},
	TILES.belt_corner:{
		"scene":preload("res://tiles/belts/belt_corner/belt_corner.tscn"),
		"cost":10
	},
	TILES.belt_merger:{
		"scene":preload("res://tiles/belts/belt_merger/belt_merger.tscn"),
		"cost":10
	},
	TILES.belt_splitter:{
		"scene":preload("res://tiles/belts/belt_splitter/belt_splitter.tscn"),
		"cost":10
	},
	TILES.belt_launcher:{
		"scene":preload("res://tiles/belts/belt_launcher/belt_launcher.tscn"),
		"cost":10
	},
	TILES.item_black_hole:{
		"scene":preload("res://tiles/item_black_hole/item_black_hole.tscn"),
		"cost":10
	},
	TILES.furnace:{
		"scene":preload("res://tiles/machines/furnace/furnace.tscn"),
		"cost":10
	},
	TILES.sewage_port:{
		"scene":preload("res://tiles/sewage_port/sewage_port.tscn"),
		"cost":10
	},
	TILES.item_creator:{
		"scene":preload("res://tiles/debug/item_creator/item_creator.tscn"),
		"cost":10
	}
}

func get_tile(tile:TILES):
	return states[tile]

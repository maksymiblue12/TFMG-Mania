class_name World
extends Node2D

@onready var main_grid:Grid=$Grid
@onready var power_grid:Grid=$PowerGrid

enum GRIDS {main,power}

var current_grid:GRIDS=GRIDS.main

func _init() -> void:
	GameState.world=self

func _ready() -> void:
	GameState.init_state()

func change_grid():
	if (current_grid==GRIDS.main):
		main_grid.visible=false
		power_grid.visible=true
		GameState.ui.set_change_grid_button_text("Main Grid")
		GameState.ui.set_tile_picker_domain(&"Power")
		current_grid=GRIDS.power
		$Camera.set_active_grid(power_grid)
	elif (current_grid==GRIDS.power):
		main_grid.visible=true
		power_grid.visible=false
		GameState.ui.set_change_grid_button_text("Power Grid")
		GameState.ui.set_tile_picker_domain(&"Main")
		current_grid=GRIDS.main
		$Camera.set_active_grid(main_grid)
	GameState.set_placable_tile(&"belt")

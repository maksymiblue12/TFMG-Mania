class_name EasterEggs
extends Node2D

signal frog_belt(on:bool)

var frog_belts_on:bool=false

func toggle_frog_belts():
	frog_belts_on=!frog_belts_on
	frog_belt.emit(frog_belts_on)

func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("toggle_frog")):
		toggle_frog_belts()

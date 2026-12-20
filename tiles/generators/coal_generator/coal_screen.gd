extends Control

@onready var graph:PowerGraph=$CenterContainer/Panel/MarginContainer/VBoxContainer/HBoxContainer/ColorRect

var source:Building
var end_function:Callable

var timer_stop_delay:float=250
var timer_stop_time:float=-1

func load_data(_source:Building,_end_function:Callable):
	source=_source
	end_function=_end_function

func _ready() -> void:
	graph.source=source

func _process(_delta: float) -> void:
	graph.queue_redraw()

func _on_button_pressed() -> void:
	end_function.call()

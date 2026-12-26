extends Control

var on_close:Callable

func load_data(_on_close:Callable):
	on_close=_on_close

func _on_stuff_pressed() -> void:
	OS.shell_open("https://www.youtube.com/watch?v=VHbHDAOdqv0")

func _on_close_pressed() -> void:
	on_close.call()
	queue_free()

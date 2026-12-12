extends Node2D

func _ready() -> void:
	await RenderingServer.frame_post_draw
	var image=$SubViewport.get_texture().get_image()
	image.save_png("res://assets/textures/buildings/belt_corner.png")

extends TileMapLayer


func _ready() -> void:
	var ts=[Vector2i(0,0),Vector2i(0,1),Vector2i(1,0)]
	var s=10
	for i in range(-s,s):
		for j in range(-s,s):
			set_cell(Vector2i(i,j),5,ts[randi_range(0,2)])

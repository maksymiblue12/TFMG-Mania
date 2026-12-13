class_name LauncherPath
extends BeltPath

var max_scale:Vector2=Vector2(1.5,1.5)

#region Lifecycle
func _process(delta: float) -> void:
	super._process(delta)
	for item in items:
		var p=item.offset/length
		if (p<=0.5):
			item.scale=lerp(Vector2(1,1),max_scale,p*2)
		else:
			item.scale=lerp(max_scale,Vector2(1,1),p*2-1)
#endregion

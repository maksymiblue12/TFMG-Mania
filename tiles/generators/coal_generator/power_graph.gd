class_name PowerGraph
extends ColorRect

var source:Building

var amount_of_seconds:float=10
var max_value:float=10

func get_points():
	var ps:PackedVector2Array=PackedVector2Array()
	var w=size.x
	var h=size.y
	if (source not in GameState.power_manager.building_metrics):
		ps.append(Vector2(0,h))
		ps.append(Vector2(w,h))
		return ps
	var dt:Array=GameState.power_manager.building_metrics[source]["data"].duplicate()
	if (dt.is_empty()):
		ps.append(Vector2(0,h))
		ps.append(Vector2(w,h))
		return ps
	var et=Time.get_ticks_msec()
	var st=et-amount_of_seconds*1000
	var time_diff=amount_of_seconds*1000
	var times=[]
	dt.reverse()
	for d in dt:
		if (d.get("end",et)>st):
			times.insert(0,d)
	if (times.is_empty()):
		ps.append(Vector2(0,h))
		ps.append(Vector2(w,h))
		return ps
	ps.append(Vector2(0,h))
	var ts=(times[0]["start"]-st)/time_diff
	ts=clampf(ts,0,1)
	ps.append(Vector2(ts*w,h))
	for t in times:
		var s=(t["start"]-st)/time_diff
		s=clampf(s,0,1)
		var e=1-(t.get("end",et)-st)/time_diff
		ps.append(Vector2(s*w,t["amount"]/max_value*h))
		ps.append(Vector2(e*w,t["amount"]/max_value*h))
	var ts2=(times[-1]["start"]-st)/time_diff
	ts2=clampf(ts2,0,1)
	var te=1-(times[-1].get("end",et)-st)/time_diff
	te=clampf(te,0,1)
	ps.append(Vector2(ts2*w,te*h))
	ps.append(Vector2(w,h))
	return ps

func _draw() -> void:
	var points=get_points()
	draw_polyline(points,Color(1.0, 1.0, 1.0, 1.0))
